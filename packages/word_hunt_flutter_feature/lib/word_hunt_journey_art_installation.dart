part of 'word_hunt_journey_art.dart';

/// Generated Journey artwork assembled for feature-branch owner acceptance.
/// Original masters stay outside the Flutter bundle.
final _fenerWorld = _journeyAsset('fener/shore/world');

JourneyArtRegistry _installedJourneyArtRegistry() => JourneyArtRegistry([
  JourneyArtKit(
    themeId: 'fener_shore_v1',
    worldBackdrop: _fenerWorld,
    baseAtmosphere: _journeyAsset('fener/shore/base'),
    leftEnvironment: [_journeyAsset('fener/shore/left_01')],
    landmarkAssets: {
      1: _journeyAsset('fener/shore/arrival_light'),
      20: _journeyAsset('fener/shore/coast_marker'),
    },
  ),
  JourneyArtKit(
    themeId: 'fener_cliffs_v1',
    worldBackdrop: _fenerWorld,
    baseAtmosphere: _journeyAsset('fener/cliffs/base'),
    rightEnvironment: [
      _journeyAsset('fener/cliffs/right_01'),
      _journeyAsset('fener/cliffs/right_02'),
    ],
    landmarkAssets: {
      50: _journeyAsset('fener/cliffs/distant_beacon'),
    },
  ),
  JourneyArtKit(
    themeId: 'fener_approach_v1',
    worldBackdrop: _fenerWorld,
    baseAtmosphere: _journeyAsset('fener/approach/base'),
    leftEnvironment: [_journeyAsset('fener/approach/left_01')],
    landmarkAssets: {
      75: _journeyAsset('fener/approach/lighthouse_approach'),
    },
  ),
  JourneyArtKit(
    themeId: 'fener_beacon_v1',
    worldBackdrop: _fenerWorld,
    baseAtmosphere: _journeyAsset('fener/beacon/base'),
    rightEnvironment: [
      _journeyAsset('fener/beacon/right_01'),
      _journeyAsset('fener/beacon/right_02'),
    ],
    landmarkAssets: {
      100: _journeyAsset('fener/beacon/main_lighthouse'),
    },
  ),
  JourneyArtKit(
    themeId: 'forest_v1',
    worldBackdrop: _journeyAsset('biomes/forest/world'),
    baseAtmosphere: _journeyAsset('biomes/forest/base'),
    leftEnvironment: [
      _journeyAsset('biomes/forest/terrain'),
      _journeyAsset('biomes/forest/terrain_low'),
    ],
    landmarkAssets: {1000: _journeyAsset('biomes/forest/ancient_fir')},
  ),
  JourneyArtKit(
    themeId: 'sky_v1',
    worldBackdrop: _journeyAsset('biomes/sky/world'),
    baseAtmosphere: _journeyAsset('biomes/sky/base'),
    leftEnvironment: [
      _journeyAsset('biomes/sky/terrain'),
      _journeyAsset('biomes/sky/terrain_low'),
    ],
    landmarkAssets: {250: _journeyAsset('biomes/sky/observatory')},
  ),
  JourneyArtKit(
    themeId: 'night_v1',
    worldBackdrop: _journeyAsset('biomes/night/world'),
    baseAtmosphere: _journeyAsset('biomes/night/base'),
    leftEnvironment: [
      _journeyAsset('biomes/night/terrain'),
      _journeyAsset('biomes/night/terrain_low'),
    ],
  ),
  JourneyArtKit(
    themeId: 'coast_v1',
    worldBackdrop: _journeyAsset('biomes/coast/world'),
    baseAtmosphere: _journeyAsset('biomes/coast/base'),
    leftEnvironment: [
      _journeyAsset('biomes/coast/terrain'),
      _journeyAsset('biomes/coast/terrain_low'),
    ],
    landmarkAssets: {500: _journeyAsset('biomes/coast/sea_arch')},
  ),
]);

JourneyArtAsset _journeyAsset(String slot) {
  final (size, digest, fit) = _journeyExports[slot]!;
  return JourneyArtAsset(
    path: 'assets/word_hunt/journey/$slot.webp',
    intrinsicSize: size,
    sha256: digest,
    fit: fit,
  );
}

const _journeyExports = <String, (Size, String, BoxFit)>{
  'fener/shore/base': (Size(768, 768),
      '6f05922e254ff685ab0229d56bc9073c62e7e4058839729863a431194e7a6124', BoxFit.fitWidth),
  'fener/shore/left_01': (Size(504, 896),
      '869921c8865eb2bf4aeb539cb56717f7e4d87b653bb1a014bd5fd3524df981a5', BoxFit.contain),
  'fener/shore/arrival_light': (Size(420, 460),
      '84e176d6e22a2ba71331e7badf5f9460ede6bee208f5c3ceb0288f78d0d82271', BoxFit.contain),
  'fener/shore/coast_marker': (Size(420, 460),
      '0ef9c87bcb995d1e9f2748f20c5bd565582d052475f7dc6d575e37db25a97381', BoxFit.contain),
  'fener/cliffs/base': (Size(768, 768),
      '0d64e6c28a4a3a792c60082a1bbaa9faaafe910eb1430965203e6d9ced4067c5', BoxFit.fitWidth),
  'fener/cliffs/right_01': (Size(504, 896),
      '3281c172a8fea4f24d65ff8ba9a3c3b48db6ce1b21abb1747880e6caf0de773c', BoxFit.contain),
  'fener/cliffs/distant_beacon': (Size(420, 460),
      '44992a97e3edce43703839441477f93a646691d914aa26e2f937a75e3865a00e', BoxFit.contain),
  'fener/approach/base': (Size(768, 768),
      '75592458487e65a313f5f71ee80e711099b1b20c86e5e059e91b4c4fc2a844d7', BoxFit.fitWidth),
  'fener/approach/left_01': (Size(504, 896),
      '4321e8394ec545eeed51e37c87cf9ed449337573b13e96b64690c2298c610f6f', BoxFit.contain),
  'fener/approach/lighthouse_approach': (Size(384, 512),
      'df549a4edb36a727c13202bd4a513f701e75302090d5b86303c76d3a60f93aad', BoxFit.contain),
  'fener/beacon/base': (Size(768, 768),
      '3d49cc235e79fccd3a377d3c501f1662b66177abe3d4436fa9d2c3325a4b7cc5', BoxFit.fitWidth),
  'fener/beacon/right_01': (Size(504, 896),
      '1b821ccfffe55b93a2f94c4b8c4ebcb8ce806a34b29a370966dcd95f5f7a59df', BoxFit.contain),
  'fener/beacon/main_lighthouse': (Size(384, 512),
      '363f89d81c8baa8e2933d686b7e5758a7b8f805160689c7bf2f33b673f919a35', BoxFit.contain),
  'biomes/forest/base': (Size(768, 768),
      '4a4b7ff4f2220368df2f132c1eb41e217d9e8ff02609261ee27f2cfdae1b60a2', BoxFit.fitWidth),
  'biomes/forest/ancient_fir': (Size(384, 512),
      '13e1a7b2cc7a6cf07bc68f082897a01ac480c97dbccf568b0ba40a2ac3d5a31d', BoxFit.contain),
  'biomes/sky/base': (Size(768, 768),
      '4a68bc28969fa917d2b0243cbd8089f42ebfcead1de7367dc3578dd6e832534c', BoxFit.fitWidth),
  'biomes/sky/observatory': (Size(420, 460),
      '34c77b10dd0bd8418423ae52dfad1a6bcf65dc178115bf5ea7bfcf8d76b93d13', BoxFit.contain),
  'biomes/night/base': (Size(768, 768),
      '50b59db50ac1f73623de18c95e1180f1c58392f9718bd2b690ccf4d94e1ad0cf', BoxFit.fitWidth),
  'biomes/coast/base': (Size(768, 768),
      'a17f3455fa65e2212bfe63202ff75abb9fae709a3c30a9cd78170f56949eb38b', BoxFit.fitWidth),
  'biomes/coast/sea_arch': (Size(420, 460),
      'd8867fbf5baf5c419349d5f2d34eee96e65a29372198f50aa51f2a2c0e0e29fc', BoxFit.contain),
  'biomes/coast/terrain': (Size(512, 768),
      'eb3d07fbd516deb8a91a7655c3b83de75b70fd9a8bc85925ad343430c7d465cb', BoxFit.contain),
  'biomes/forest/terrain': (Size(512, 768),
      '2335c24c299eb524bf2b1419651862d488136012c15331503aff2699b85f3fdb', BoxFit.contain),
  'biomes/sky/terrain': (Size(512, 619),
      'd1612691f312a88369239e7b3d0e58090284c64d457cf7b558b686347e6d33c3', BoxFit.contain),
  'biomes/night/terrain': (Size(512, 768),
      'c44df2d722e61830ec0000c76b857ce7ea7c50b738608a8a51d7955ae91af786', BoxFit.contain),
  'fener/cliffs/right_02': (Size(512, 468),
      'c8730f0f7667cf0441f678a395ced3b4314b7b3bb5d0c77e1f5709c66e6b3b0f', BoxFit.contain),
  'fener/beacon/right_02': (Size(512, 553),
      'c63d44edbb21e00a94899a9fdf53d28f2c9df7bc429ce4d7fdc273f9c53429d8', BoxFit.contain),
  'biomes/forest/terrain_low': (Size(512, 256),
      'f0d45298b50c457190268ff39854f54cc009953ee90197a9fc6ad6aacaa61301', BoxFit.contain),
  'biomes/coast/terrain_low': (Size(512, 256),
      '1f4fe1cd1728e5e3471ff1576e0f1d9495fcd0ab9d97bb05c88efc7e7ac54f4a', BoxFit.contain),
  'biomes/night/terrain_low': (Size(512, 256),
      'f7af88ff54fdec3a1f50110164a4cfdaaff88d6640bc412d58c59facb553fae5', BoxFit.contain),
  'biomes/sky/terrain_low': (Size(512, 256),
      '26f5023763beb1af3cde51b49c891876b335dc41ac3e69033f063f73b69ecd30', BoxFit.contain),
  'biomes/coast/world': (Size(768, 768),
      'd5fe7ece481d59b409e1937175ebf65eee33cd5bb68bffa8bfc21d1e0753568d', BoxFit.fill),
  'biomes/forest/world': (Size(768, 768),
      '84465b36edcd25ed395d02f9b7458103b155661679f530b6f01dafd3ceab1a13', BoxFit.fill),
  'biomes/sky/world': (Size(768, 768),
      '9d8b22a85a3614a2b42336f27a94ef069be9ae3015bc526c6483ffacd9e1cff0', BoxFit.fill),
  'biomes/night/world': (Size(768, 768),
      'e12da7185811c32fc78570ea31daa102b16d23596d4f9467b391bb7aded48217', BoxFit.fill),
  'fener/shore/world': (Size(768, 768),
      '278f88f70ff9c5ad1c8de7718f3a752847dfe8b517e0cfd805d0c7951438a7c1', BoxFit.fill),
};
