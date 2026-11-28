part of 'word_hunt_journey_art.dart';

/// Generated coastal artwork assembled for feature-branch owner acceptance.
/// Original masters stay outside the Flutter bundle.
JourneyArtRegistry _fenerBurnuArtRegistry() => JourneyArtRegistry([
  JourneyArtKit(
    themeId: 'fener_shore_v1',
    baseAtmosphere: _fenerAsset('shore/base'),
    leftEnvironment: [_fenerAsset('shore/left_01')],
    landmarkAssets: {
      1: _fenerAsset('shore/arrival_light'),
      20: _fenerAsset('shore/coast_marker'),
    },
  ),
  JourneyArtKit(
    themeId: 'fener_cliffs_v1',
    baseAtmosphere: _fenerAsset('cliffs/base'),
    rightEnvironment: [_fenerAsset('cliffs/right_01')],
    landmarkAssets: {
      50: _fenerAsset('cliffs/distant_beacon'),
    },
  ),
  JourneyArtKit(
    themeId: 'fener_approach_v1',
    baseAtmosphere: _fenerAsset('approach/base'),
    leftEnvironment: [_fenerAsset('approach/left_01')],
    landmarkAssets: {
      75: _fenerAsset('approach/lighthouse_approach'),
    },
  ),
  JourneyArtKit(
    themeId: 'fener_beacon_v1',
    baseAtmosphere: _fenerAsset('beacon/base'),
    rightEnvironment: [_fenerAsset('beacon/right_01')],
    landmarkAssets: {
      100: _fenerAsset('beacon/main_lighthouse'),
    },
  ),
]);

JourneyArtAsset _fenerAsset(String slot) {
  final (size, digest, fit) = _fenerExports[slot]!;
  return JourneyArtAsset(
    path: 'assets/word_hunt/journey/fener/$slot.webp',
    intrinsicSize: size,
    sha256: digest,
    fit: fit,
  );
}

const _fenerExports = <String, (Size, String, BoxFit)>{
  'shore/base': (Size(768, 768),
      '6f05922e254ff685ab0229d56bc9073c62e7e4058839729863a431194e7a6124', BoxFit.fitWidth),
  'shore/left_01': (Size(504, 896),
      '869921c8865eb2bf4aeb539cb56717f7e4d87b653bb1a014bd5fd3524df981a5', BoxFit.contain),
  'shore/arrival_light': (Size(420, 460),
      '84e176d6e22a2ba71331e7badf5f9460ede6bee208f5c3ceb0288f78d0d82271', BoxFit.contain),
  'shore/coast_marker': (Size(420, 460),
      '0ef9c87bcb995d1e9f2748f20c5bd565582d052475f7dc6d575e37db25a97381', BoxFit.contain),
  'cliffs/base': (Size(768, 768),
      '0d64e6c28a4a3a792c60082a1bbaa9faaafe910eb1430965203e6d9ced4067c5', BoxFit.fitWidth),
  'cliffs/right_01': (Size(504, 896),
      '3281c172a8fea4f24d65ff8ba9a3c3b48db6ce1b21abb1747880e6caf0de773c', BoxFit.contain),
  'cliffs/distant_beacon': (Size(420, 460),
      '44992a97e3edce43703839441477f93a646691d914aa26e2f937a75e3865a00e', BoxFit.contain),
  'approach/base': (Size(768, 768),
      '75592458487e65a313f5f71ee80e711099b1b20c86e5e059e91b4c4fc2a844d7', BoxFit.fitWidth),
  'approach/left_01': (Size(504, 896),
      '4321e8394ec545eeed51e37c87cf9ed449337573b13e96b64690c2298c610f6f', BoxFit.contain),
  'approach/lighthouse_approach': (Size(384, 512),
      'df549a4edb36a727c13202bd4a513f701e75302090d5b86303c76d3a60f93aad', BoxFit.contain),
  'beacon/base': (Size(768, 768),
      '3d49cc235e79fccd3a377d3c501f1662b66177abe3d4436fa9d2c3325a4b7cc5', BoxFit.fitWidth),
  'beacon/right_01': (Size(504, 896),
      '1b821ccfffe55b93a2f94c4b8c4ebcb8ce806a34b29a370966dcd95f5f7a59df', BoxFit.contain),
  'beacon/main_lighthouse': (Size(384, 512),
      '363f89d81c8baa8e2933d686b7e5758a7b8f805160689c7bf2f33b673f919a35', BoxFit.contain),
};
