import unittest

from tools.word_hunt_batch_generator import FactoryError, count_occurrences
from tools.word_hunt_journey_content import compile_journey, publication_indexes, verify_installed


class JourneyContentTest(unittest.TestCase):
    def setUp(self):
        self.published = {
            "schemaVersion": 1,
            "kind": "JOURNEY_PUBLISHED_PREFIX",
            "infoCardIds": ["info-a"],
            "levels": [],
        }
        self.level = {
            "id": "reviewed-board",
            "index": 1,
            "type": "normal",
            "targetWords": ["LAVANTA", "YELPAZE"],
            "bonusWords": ["CEYLAN"],
            "starRules": {"twoStarMaxMistakes": 2, "threeStarMaxMistakes": 0},
        }
        self.source = {
            "schemaVersion": 1,
            "seed": 81,
            "sourceReference": "Editorial fixture",
            "levels": [self.level],
        }

    def test_deterministic_candidate_with_exact_physical_paths(self):
        result = compile_journey(self.source, self.published)
        self.assertEqual(result, compile_journey(self.source, self.published))
        self.assertEqual(result["kind"], "NON_PRODUCTION_JOURNEY_CANDIDATE")
        level = result["levels"][0]
        for word in level["targetWords"] + level["bonusWords"]:
            self.assertEqual(count_occurrences(level["grid"], word), 1)

    def test_crosses_legacy_boundary_and_large_ordinals(self):
        # The normalizer and generator should use global ordinals. The
        # publication check is linear and does not load any game assets.
        for frontier in (99, 15000):
            self.published["levels"] = [
                {"id": f"fixture-{n}", "index": n, "grid": [str(n)],
                 "targetWords": [f"fixture-{n}"], "bonusWords": []}
                for n in range(1, frontier + 1)
            ]
            self.level["index"] = frontier + 1
            level = compile_journey(self.source, self.published)["levels"][0]
            self.assertEqual(level["index"], frontier + 1)
            self.assertEqual(level["type"], "normal")

    def test_refuses_duplicate_and_noncontiguous_candidates(self):
        first = compile_journey(self.source, self.published)["levels"][0]
        self.published["levels"] = [first]
        with self.assertRaisesRegex(FactoryError, "L2"):
            compile_journey(self.source, self.published)
        self.level.update(index=2, id="reviewed-board-2")
        with self.assertRaisesRegex(FactoryError, "LAVANTA"):
            compile_journey(self.source, self.published)
        self.level.update(targetWords=["ZAMBAK"], bonusWords=["KAZMA"])
        artifact = compile_journey(self.source, self.published)
        self.assertEqual(artifact["levels"][0]["index"], 2)
        first["index"] = 2
        with self.assertRaisesRegex(FactoryError, "publication order"):
            publication_indexes(self.published)

    def test_refuses_unreviewed_metadata_and_route_final(self):
        for update, message in (
            ({"infoCardIds": ["unknown"]}, "Unknown Journey info card"),
            ({"type": "routeFinal"}, "no route final"),
            ({"type": "challenge"}, "require a time limit"),
            ({"type": "challenge", "timeLimitSeconds": 40,
              "starRules": {"threeStarMaxSeconds": 41}}, "outside playable time"),
        ):
            with self.subTest(update=update):
                levels = [dict(self.level, **update)]
                with self.assertRaisesRegex(FactoryError, message):
                    compile_journey(dict(self.source, levels=levels), self.published)
        with self.assertRaisesRegex(FactoryError, "sourceReference"):
            compile_journey(dict(self.source, sourceReference=" "), self.published)


    def test_reproduces_installed_batch_and_checks_lexicon(self):
        compiled = compile_journey(self.source, self.published)["levels"]
        self.published["levels"] = compiled
        vocab = set(self.level["targetWords"] + self.level["bonusWords"])
        future_level = dict(self.level, index=2, id="next-reviewed-board",
                            targetWords=["ZAMBAK"], bonusWords=["KAZMA"])
        future_source = dict(self.source, levels=[future_level])
        future_batch = compile_journey(future_source, self.published)["levels"]
        self.published["levels"] += future_batch
        self.assertEqual(verify_installed(self.source, self.published, vocab), 1)
        with self.assertRaisesRegex(FactoryError, "locked vocabulary"):
            verify_installed(self.source, self.published, {"LAVANTA"})
        self.published["levels"][0]["grid"][0] = "BBBBBBBB"
        with self.assertRaisesRegex(FactoryError, "published grid differs"):
            verify_installed(self.source, self.published, vocab)
