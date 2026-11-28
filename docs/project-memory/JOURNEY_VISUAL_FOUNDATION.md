# Journey / Fener Burnu visual foundation v1

Source base: `52d490d1706eb9a93c9f6688a8c1c38074063867`.
This is a procedural production foundation, not final raster art, release,
physical-device acceptance, or publication of new level payloads.

## One continuous world

Geometry remains deterministic and chunk-local (20 rows / chunk, 112px pitch,
68px hitbox). Chunk IDs are rendering internals, not player-facing regions.
The existing virtualized map mounts bounded tiles/nodes regardless of catalog
size. No hand-authored node coordinates or per-ten-level maps are introduced.

`JourneyThemeSchedule.production` is the presentation source of truth:

| Visual range | Identity | Direction | Landmark |
|---|---|---|---|
| 1–20 | fener_shore_v1 | Calm indigo shoreline, low motif density | L1 arrival light, L20 coast marker |
| 21–50 | fener_cliffs_v1 | Deeper sea, cliff/harbor trace | L50 distant beacon |
| 51–75 | fener_approach_v1 | Darker cape approach, warmer lights | L75 approaching lighthouse |
| 76–100 | fener_beacon_v1 | Main beacon band, strongest warm accent | L100 lighthouse visual milestone |

Each band fades from its predecessor over at most ten levels. L101 blends from
the actual L100 beacon palette to the next configured biome. Generic ordered,
contiguous band records permit future regions; the bounded cyclic fallback is
presentation-only and never grants access or publishes synthetic content.

## Layer / final-art seam

1. Shared row-endpoint background gradients (identical endpoints across chunks).
2. Seeded, bounded side motifs (two per row).
3. Sparse procedural coastal landmarks, never runtime nodes.
4. Dual-tone path and opaque node plates.
5. Runtime labels, locks, stars and controls; never baked into background art.

Art is clipped to 28px edge strips, leaving the geometry's minimum 34px outer
hitbox gap intact at 360/412 widths. Center-lane contrast is controlled by the
shared gradient, not by an arbitrary noisy photograph. Landmark rendering is
IgnorePointer/ExcludeSemantics and does not modify gameplay eligibility.

`JourneyArtAsset` retains path, intrinsic dimensions, SHA-256, BoxFit and focal
point metadata. It is currently a **metadata seam**, not a shipping raster
loader: `JourneyBackgroundPainter` renders procedural proof. Final raster
integration still needs an explicitly tested tile/row sampling adapter and
asset registration; setting `art` alone must not be described as final-art
delivery. Do not reuse a single finite Harbor screenshot as a repeating map.

### Direct art brief

Create a modular vertical coastal environment kit for a continuous mobile
journey: stylized-realistic premium illustration, indigo/navy sea, weathered
stone and copper, restrained turquoise reflections, warm amber lanterns and
lighthouse. Calm shore evolves into cliffs and a dramatic cape; no category or
world-selection boundary. Composition must leave the entire central route
corridor quiet and low-frequency. Edge landmarks have readable silhouettes;
their light must not obscure runtime text. No baked numbers, stars, locks,
nodes, path, words, UI, logos or lettering. Orthographic/near-orthographic
camera with consistent scale; no perspective that requires manual node moves.
Supply seamless vertical transition strips and side landmark cutouts, not ten
independent maps. Prefer lossless source masters; runtime WebP/export dimensions,
hashes, focal points and crop rules require measured adapter acceptance before
production registration. Do not certify arbitrary new raster art from palette
samples alone.

## Production gameplay readability

`JourneyGameplayVisual` reuses the canonical production scene and gameplay
engine, but removes background-dependent grid image plates from Journey's
presentation. Normal/found/selected/error cells and target/bonus panels are
opaque surfaces. The exact foreground/surface colors must pass 4.5:1 contrast
before the presentation is returned. An unsafe combination throws, rather than
silently reducing the threshold. Existing theme scrim correction and normalized
safe area remain reusable for future artwork; opaque board surfaces are the
current actual guarantee independent of background sampling/filtering.

Light-on-dark and dark-on-light are supported; legacy route skins, grid/input,
scoring, challenge rules, Save v1 and schema3 are untouched. Future themes that
cannot produce readable actual state surfaces must fail closed.

## Proof / acceptance

The new production-visual test covers band ranges, landmark presence, L100→101,
contrast of actual cell/panel states, edge-art exclusion, 68px hitboxes, bounded
mounted backgrounds and deterministic captures at 360×800 and 412×915.
Opt-in `JOURNEY_VISUAL_PROOF_DIR` writes local Flutter test renders outside the
repository; `JOURNEY_VISUAL_FONT_DIR` supplies existing SDK fonts.
L1/20/21/50/75/100/101 proofs use metadata-only inspection, not unlocked new
production payloads. Local widget proof does not establish Android/physical
memory, performance, or owner visual acceptance. Final premium raster art and
physical-device aesthetic/readability review remain separate gates.

## Phase 2 adapter continuation

The raster integration gap above is now addressed by `word_hunt_journey_art.dart`.
See `JOURNEY_FENER_ART_PACK_SPEC.md` for exact layer/slot/validation/resource
contracts. The production registry on the feature branch contains the
four-band Fener candidate and four repeating biome kits. Physical aesthetic
acceptance is pending.


## Journey publication and acceptance

The append-only order in `word_hunt_journey_publication.dart` feeds both
the production catalog and the gameplay resolver. L1–40 keep their
original Başlangıç Limanı payloads. L41–48 reuse Kristal Vadisi local
L1–3 and L5–9 from the production corpus lock. Adaptation assigns
global ordinals while preserving the ID, puzzle, bonus, info cards,
scoring and timed challenge. Local L4 contains a duplicate Journey
bonus (RENK). Local L10 retains its legacy route-final behavior.
Both stay out of this Journey publication. L49–62 continue with
verified boards from Kadim Orman, Yeraltı Krallığı, Kayıp Şehir,
Güneş İmparatorluğu and Gökyüzü Adaları, in the order recorded by the
publication source. L63–86 add 24 deterministic 8×8 boards grouped by
subject from 144 unused words in the checked-in legacy production corpus.
L70, L75 and L85 are 60-second challenges. CI recompiles the authored batch,
compares each gameplay field and checks the source vocabulary. An existing
L40 clear opens L41 via the same Save v1 prefix. Unavailable L87 retains
the published-end message after an L86 clear.

For the next batch, supply ordered Turkish targets and bonuses (including
editorial provenance), difficulty/timer settings and applicable sourced
info cards. Use the Journey editorial compiler for new puzzles, followed by
corpus QA and answer-path verification. For reused
approved puzzles, verify global word/grid overlap and physical solution
uniqueness against the whole Journey prefix before appending. The
production projection must supply a contiguous ordinal and unique payload
ID for every level. Art, map geometry and save namespace are independent
of that publication step.

PR #231 standalone validation runs the Journey widget/domain/regression
suite on the exact feature head. It uploads map widget captures and a
debug owner APK with source SHA and checksum. On Android use the owner
entry to inspect the four Fener seams, later themes and L15000, then
verify gameplay touch, legibility, the L41 opening after an L40 clear,
the L44 timer, Android back, restart and the L86 endpoint. APK debug proof
uses the development build. Merge, permanent signing and Play require
separate owner authority.

### Editorial input after the current prefix

Download `Journey-published-prefix-<SHA>` from standalone CI. The export
is derived from the exact production payload list. An editor supplies
UTF-8 JSON with `schemaVersion: 1`, a deterministic integer `seed`,
`sourceReference` identifying the approved word source or review,
and `levels` in append order. Each level uses `id`, global `index`,
`type` (normal, challenge or bonus), `targetWords`, `bonusWords` and
`starRules`; challenge levels also provide `timeLimitSeconds`. Optional
`infoCardIds` must exist in the published info-card list and be fact-checked.

```sh
python3 -m tools.word_hunt_journey_content \
  --published published.json --input editorial.json --output candidates.json
```

The Journey compiler shares the legacy generator's deterministic grid
and exact-one path rules. It rejects global duplicates and gaps, runs
past L100 without a route final, and emits a candidate artifact with
publication/source digests. The artifact is review input. Reviewed
payloads append to the production list and go through the same
regression suite before publication.

### Final acceptance revision

Gameplay selects the current Journey kit's atmosphere as its scene.
The two-size proof awaits a decoded frame in the production widget and
captures initial, selected, found and finish-ready states. Gameplay
plates remain opaque and the accent used for found words meets the same
4.5:1 threshold. Terrain uses a stable bank flip, size and vertical
offset per four-row group. All four repeating biomes have distinct tall and low transparent
terrain. Fener’s cliffs and beacon bands alternate two silhouettes.
The 30 WebPs are reusable across ordinals. Prestige landmarks span the outer bank above the terrain.
The L100 lighthouse has a localized amber halo.

Editorial L87–93 append seven 8×8 boards using 41 additional words from
the locked production vocabulary. Both editorial batches are
reproduced by CI from the exported runtime publication prefix. Eight
unused words still fit the compiler alphabet but do not form further
editorially coherent boards at the same quality bar. The ninth
remaining spelling, RÜZGÂR, requires a character outside this compiler's
alphabet and overlaps an existing answer variant. L94 requires a new
approved editorial batch in the schema above.
