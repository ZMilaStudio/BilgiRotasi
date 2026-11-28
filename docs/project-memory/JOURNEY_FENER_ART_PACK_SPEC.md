# Journey raster art installation contract — Fener Burnu

The feature branch installs the Fener Burnu candidate in
`JourneyArtRegistry.production`. Its 13 generated and exported WebPs cover
four atmosphere tiles, one alternating-side terrain per band and all five
landmarks. The release branch and owner aesthetic acceptance are separate.
The procedural map remains the fallback for unavailable raster layers.

## Layer order and identity

1. Existing procedural palette/fallback (28px procedural edge clipping retained).
2. Full-width low-frequency vertically seamless atmosphere tile.
3. Transparent side environment variants; optional seamless atmosphere overlay.
4. Single-owner sparse landmark cutout.
5. Soft route-following navy veil (default width 104 logical px, alpha .28,
   blur sigma 18), below the outlined runtime route and opaque runtime nodes.
6. Existing path, 68x68 nodes, semantics/actions and UI.

`JourneyArtKit` and `JourneyArtRegistry` are keyed by schedule theme ID only.
Save/catalog/progression must never query the registry or store art IDs. The
map consumes the default registry; tests can inject `MemoryImage` through
`JourneyArtProvider`. `AssetImage` is the production default. No gameplay,
frontier, unlock, content publication, migration or legacy-selector change.

## Installed art slots

Root: `assets/word_hunt/journey/fener/`. Masters stay outside the Flutter bundle.

| Range | Theme ID | Base | Installed terrain |
| --- | --- | --- | --- |
| 1–20 | fener_shore_v1 | shore/base.webp | shore/left_01.webp |
| 21–50 | fener_cliffs_v1 | cliffs/base.webp | cliffs/right_01.webp |
| 51–75 | fener_approach_v1 | approach/base.webp | approach/left_01.webp |
| 76–100 | fener_beacon_v1 | beacon/base.webp | beacon/right_01.webp |

The opposite side, an optional per-band `atmosphere.webp` and additional numbered side variants can be added after visual review.
Only the base is required to activate a kit. Landmarks are owned by the band
containing the ordinal, not by both themes during a transition:

| Ordinal | Owner | Path | Intent |
| --- | --- | --- | --- |
| 1 | shore | shore/arrival_light.webp | arrival lantern |
| 20 | shore | shore/coast_marker.webp | coastal marker |
| 50 | cliffs | cliffs/distant_beacon.webp | distant beacon |
| 75 | approach | approach/lighthouse_approach.webp | architecture approach |
| 100 | beacon | beacon/main_lighthouse.webp | dominant lighthouse silhouette |

Future themes register the same model without renderer switches. A declared
`transitionPartner` must exist in the registry. Palette-only/fallback partner
is allowed when no partner is declared; L101 is currently such a future biome.

## Deterministic placement / crop

Base repeats vertically, phase anchored to global ordinal Y, NOT chunk-local
scroll position. Author matching top/bottom tile edges. Runtime fitWidth scales
to viewport width; base focal crop is top-centered by design, no arbitrary
per-level placements. Overlay follows the same seamless tile policy.

Side variant index = floor((ordinal-1)/4) modulo variant count. Each transparent
cutout occupies a four-row block (448 logical px) at the side, default width
32% of viewport (policy allows up to 45%). This is NOT the 28px fallback clip.
Four-row blocks align with 20-row chunks. Side cutouts must fade to transparent
at top/bottom, so changes of variant never expose rectangular edges. Fit/focal
metadata controls crop. No intentional important details underneath route.

Landmark cutouts occupy a row-height side slot (112px tall, 35% viewport width),
sit on the side opposite the algorithmic node center, and are owned once. Compose the
main lighthouse as a readable portrait silhouette at this display scale; do not
expect a giant map-sized cutout. No lighthouse duplicates in both fade partners.

## Transitions / resource budget

Schedule is authority for 20→21, 50→51, 75→76, 100→101. Old/new art opacity
interpolates vertically between adjacent row endpoints; procedural palette
bridge always exists below them. No per-row decode, empty intermediate frame,
geometry move or landmark duplication. Image tile and side alpha edges must
be validated using actual final art; code cannot certify arbitrary seam quality.

Only visible plus one-row-near resources acquire streams. Cached offscreen
chunks mount no raster resources. At supported 360x800/412x915 viewports tests
assert <=3 chunks, <=2 distinct base resources and <=16 distinct active raster
resources across mounted chunks. Per-chunk admission also fails to fallback
if either cap is exceeded (e.g. oversized/custom viewport/kit).
Decode requests fit within 768x1024, preserve aspect and disallow upscaling;
maximum requested RGBA extent ~3MiB/resource (~48MiB for 16 distinct resources).
This is an architecture ceiling, NOT a measured physical RAM PASS. GPU layers,
Flutter cache retention and total app memory need device measurement. No
Journey-owned global decoded cache; dispose local cloned handles/listeners on
resource exit, normal Flutter image caching remains in charge.

## Authoring / export brief

Premium stylized-realistic coastal mobile game environment; calm mysterious
navy/indigo/deep blue sea, weathered blue-gray stone, subtle turquoise reflection,
restrained fog and warm amber lights. Not cartoon, low-poly, photo collage,
childish, hyper-fantasy or over-saturated. Strong side silhouettes and quiet
center. No letters, logos, numbers, stars, locks, UI, nodes or baked path.

Base source: square/moderate vertical tile, recommended 768x768 or 768x1024,
low-frequency sea/fog/sky only, vertically seamless. Sides: transparent portrait
WebP/PNG, recommended master 512x1024 with transparent end fades. Landmarks:
transparent portrait master around 512x768, readable at row-slot scale. These
are recommended targets, not mandatory intrinsic dimensions. Preserve masters
outside runtime bundle. Prefer runtime WebP where alpha/quality permits.
Record actual pixel dimensions, SHA-256, BoxFit and focal point after export.
Focal alignment axes must be finite in [-1,1]. No huge single-band/15k bitmap.

## Installation validation and acceptance

1. Owner approves actual art at phone scale, including seams and crop.
2. Add assets to root Flutter bundle and standalone's existing asset-link path;
   do not replace Windows symlinks or alter accepted assets to fix local errno267.
3. Register metadata in the presentation registry; validate schedule ownership.
4. Export `registry.installationManifest()` and a JSON list from the **actual
   target app** `AssetManifest.loadFromAssetBundle(bundle).listAssets()` to TEMP.
5. Run `python tools/validate_journey_art_pack.py <manifest.json> --root <repo>
   --bundle-assets <actual-bundle-list.json>`. It validates real file, decoded
   dimensions, SHA-256, registered bundle path, duplicate paths/landmark owners,
   declared transition partner and focal metadata. No per-frame hashing.
6. Raster widget tests inject only deterministic in-memory test fixtures; these
   fixtures are not committed art or evidence of final aesthetic acceptance.
7. Debug/test keys distinguish `journey_art_procedural_fallback`,
   `journey_art_raster_active`, `journey_art_missing_fallback` and
   `journey_art_resource_fallback`. Failed image loading is handled, not a blank
   screen/uncaught missing-asset exception. Partial failed kits remain observable.
8. PR validation supplies Linux captures and a non-release Android debug
   proof. Physical aesthetic acceptance and on-device memory measurements
   require owner hardware.


## Owner preview on the production theme schedule

In the debug-only owner entry, open **TEST ARAÇLARI → HARİTA GÖRSEL
ÖNİZLEME**. The production theme preview starts at L1 and offers L20/L21, L50/L51,
L75/L76 and L100/L101 stops plus later landmarks and L15000. Scroll through L110 to see the complete
ten-row blend after L100. This view uses the production theme schedule
and normal production registry. Fener uses its registered raster kit,
including the L100→101 fade to the forest raster. Every preview ordinal is read-only and offers no gameplay action. The separate 15,000-level synthetic QA
mode retains its own palette and uses an empty raster registry.

Declare any new leaf directories in both app pubspecs because Flutter
asset directory entries are non-recursive.
Keep the existing standalone asset link. Verify the actual bundle lists
and inspect the four seams and gameplay readability on a phone at the
registered crop and scale. PR standalone validation includes the owner
preview, production visual and injected-raster widget tests.


For L101+, the production cycle reuses coast, forest, sky and night in
100-row blocks. Each has one vertically seamless raster atmosphere under
`assets/word_hunt/journey/biomes/<biome>/base.webp`. The three sparse
landmarks are `sky/observatory.webp` (L250), `coast/sea_arch.webp` (L500)
and `forest/ancient_fir.webp` (L1000). A biome kit can be extended independently. A later explicit band can
end inside a cyclic block and blend into its palette over the remaining
rows of that block. For each new biome start with one seamless atmosphere
tile, two optional side cutouts and one cutout per approved landmark in
the band. Register its schedule theme ID and verify the same bundle,
readability and phone-scale seam checks as Fener. A two-raster crossfade
uses additive premultiplied weights in an isolated layer so opaque
partners do not expose the procedural base at mid-transition.


The four installed bases are 768×768 lossless WebPs. After export their
top and bottom edges differed by at most 5/255 in any RGB channel.
Terrain is 504×896 with transparent vertical edges. Landmark WebPs
preserve their portrait proportions. Registered dimensions, focal point,
fit and exact hashes are in `word_hunt_journey_art_installation.dart`. Root CI hashes
and decodes the actual bundled files and captures the rendered seams.
Standalone CI independently checks its AssetManifest and bundle.
