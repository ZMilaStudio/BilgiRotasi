#!/usr/bin/env python3
"""Compile an editorial candidate against the current Journey publication export."""

import argparse
import json
from pathlib import Path

from tools.word_hunt_batch_generator import (
    FactoryError,
    GENERATION_CONTRACT,
    V2_COMPILER_VERSION,
    canonical_json,
    generate_level,
    load_production_corpus_lock,
    normalize_manifest,
    normalize_runtime_semantics,
    sha256_text,
)

JOURNEY_COMPILER = f"{V2_COMPILER_VERSION}-journey-v1"


def publication_indexes(publication):
    if (not isinstance(publication, dict)
            or publication.get("schemaVersion") != 1
            or publication.get("kind") != "JOURNEY_PUBLISHED_PREFIX"):
        raise FactoryError("Expected the Journey published prefix export")
    levels = publication["levels"]
    ids, words, grids = set(), set(), set()
    cards = publication["infoCardIds"]
    if len(cards) != len(set(cards)):
        raise FactoryError("Duplicate Journey info card ID")
    for ordinal, level in enumerate(levels, 1):
        level_id = level["id"]
        grid = tuple(level["grid"])
        if level["index"] != ordinal or not level_id or level_id in ids or grid in grids:
            raise FactoryError(f"Invalid Journey publication order or identity at L{ordinal}")
        ids.add(level_id)
        grids.add(grid)
        for raw in level["targetWords"] + level["bonusWords"]:
            word = normalize_runtime_semantics(raw)
            if not word or word in words:
                raise FactoryError(f"Published Journey duplicate or empty answer at L{ordinal}: {word}")
            words.add(word)
    return len(levels), ids, words, grids, set(cards)


def compile_journey(source, publication):
    expected_keys = {"schemaVersion", "seed", "sourceReference", "levels"}
    if (not isinstance(source, dict) or set(source) != expected_keys
            or source["schemaVersion"] != 1):
        raise FactoryError("Expected Journey editorial source schema 1")
    provenance = source["sourceReference"]
    if not isinstance(provenance, str) or not provenance.strip():
        raise FactoryError("An editorial sourceReference is required")
    frontier, ids, words, grids, cards = publication_indexes(publication)
    manifest = normalize_manifest({
        "schemaVersion": 2,
        "seed": source["seed"],
        "routes": [{"routeId": "journey", "levels": source["levels"]}],
    }, None, journey=True)
    candidates = manifest["routes"][0]["levels"]
    compiled = []
    for ordinal, level in enumerate(candidates, frontier + 1):
        level_id = level["id"]
        if level["index"] != ordinal or level_id in ids:
            raise FactoryError(f"Candidate must append a new payload at L{ordinal}: {level_id}")
        if not set(level["infoCardIds"]) <= cards:
            raise FactoryError(f"Unknown Journey info card at L{ordinal}")
        if (level["type"] == "challenge") != (level["timeLimitSeconds"] is not None):
            raise FactoryError(f"L{ordinal}: only challenge levels require a time limit")
        # Catch the scored thresholds that can never be reached before timeout.
        for limit in ("twoStarMaxSeconds", "threeStarMaxSeconds"):
            threshold = level["starRules"][limit]
            if threshold is not None and (
                level["timeLimitSeconds"] is None or threshold > level["timeLimitSeconds"]
            ):
                raise FactoryError(f"L{ordinal}: {limit} is outside playable time")
        for word in level["targetWords"] + level["bonusWords"]:
            if word in words:
                raise FactoryError(f"Journey answer repeated at L{ordinal}: {word}")
            words.add(word)
        generated = generate_level(
            "journey", level, manifest["seed"], compiler_version=JOURNEY_COMPILER,
        )
        grid = tuple(generated["grid"])
        if grid in grids:
            raise FactoryError(f"Journey grid repeated at L{ordinal}")
        grids.add(grid)
        ids.add(level_id)
        compiled.append(generated)
    return {
        "schemaVersion": 1,
        "kind": "NON_PRODUCTION_JOURNEY_CANDIDATE",
        "compilerVersion": JOURNEY_COMPILER,
        "generationContract": GENERATION_CONTRACT,
        "publishedPrefixDigest": sha256_text(canonical_json(publication)),
        "sourceDigest": sha256_text(canonical_json(source)),
        "sourceReference": provenance.strip(),
        "levels": compiled,
    }


def verify_installed(source, publication, vocabulary=None):
    authored = source["levels"]
    if not authored:
        raise FactoryError("Editorial batch is empty")
    first = min(level["index"] for level in authored)
    start = first - 1
    end = start + len(authored)
    if start < 0 or end > len(publication["levels"]):
        raise FactoryError("Editorial batch does not fit the published prefix")
    actual = publication["levels"][start:end]
    prefix = dict(publication, levels=publication["levels"][:start])
    expected = compile_journey(source, prefix)["levels"]
    fields = (
        "id", "index", "type", "grid", "targetWords", "bonusWords",
        "timeLimitSeconds", "infoCardIds", "starRules",
    )
    for installed, compiled in zip(actual, expected, strict=True):
        for field in fields:
            if installed[field] != compiled[field]:
                raise FactoryError(f"L{compiled['index']}: published {field} differs from editorial output")
        if vocabulary is not None:
            for word in compiled["targetWords"] + compiled["bonusWords"]:
                if word not in vocabulary:
                    raise FactoryError(f"L{compiled['index']}: word absent from locked vocabulary: {word}")
    return len(authored)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--published", type=Path, required=True)
    operations = parser.add_mutually_exclusive_group()
    operations.add_argument("--input", type=Path)
    operations.add_argument("--verify-installed", type=Path)
    parser.add_argument("--vocabulary-lock", type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    if (args.input is None) != (args.output is None):
        parser.error("--input and --output must be supplied together")
    if args.vocabulary_lock is not None and args.verify_installed is None:
        parser.error("--vocabulary-lock requires --verify-installed")
    try:
        publication = json.loads(args.published.read_text(encoding="utf-8"))
        if args.verify_installed is not None:
            vocabulary = None
            if args.vocabulary_lock is not None:
                lock = load_production_corpus_lock(args.vocabulary_lock)
                vocabulary = {word for route in lock.routes.values() for word in route.reserved_words}
            count = verify_installed(
                json.loads(args.verify_installed.read_text(encoding="utf-8")),
                publication,
                vocabulary,
            )
            print(f"{count} installed Journey boards reproduced from editorial source")
            return
        if args.input is None:
            frontier, *_ = publication_indexes(publication)
            print(f"Journey published prefix L1–{frontier} checked")
            return
        artifact = compile_journey(
            json.loads(args.input.read_text(encoding="utf-8")), publication,
        )
        with args.output.open("x", encoding="utf-8") as output:
            json.dump(artifact, output, ensure_ascii=False, indent=2)
            output.write("\n")
    except (FactoryError, KeyError, TypeError, ValueError, OSError) as error:
        parser.exit(1, f"Journey content validation failed: {error}\n")


if __name__ == "__main__":
    main()
