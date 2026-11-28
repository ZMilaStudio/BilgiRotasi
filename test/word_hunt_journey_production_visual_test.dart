import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:word_hunt_flutter_feature/word_hunt_infinite_journey_map_screen.dart';
import 'package:word_hunt_flutter_feature/word_hunt_journey_background.dart';
import 'package:word_hunt_flutter_feature/word_hunt_journey_art.dart';
import 'package:word_hunt_flutter_feature/word_hunt_journey_gameplay_visual.dart';
import 'package:word_hunt_flutter_feature/word_hunt_journey_geometry.dart';
import 'package:word_hunt_flutter_feature/word_hunt_journey_theme.dart';
import 'package:word_hunt_flutter_feature/word_hunt_screens.dart';
import 'package:word_hunt_content/word_hunt_starter_content.dart';
import 'word_hunt_journey_visual_system_test.dart' as proof;
import 'support/word_hunt_canonical_paths.dart';
import 'word_hunt_journey_real_gameplay_flow_test.dart' as gameplay;

double contrast(Color a, Color b) {
  final x = a.computeLuminance(), y = b.computeLuminance();
  return ((x > y ? x : y) + .05) / ((x > y ? y : x) + .05);
}

void main() {
  final schedule = JourneyThemeSchedule.production;
  setUpAll(() async {
    final fonts = Platform.environment['JOURNEY_VISUAL_FONT_DIR'];
    if (fonts == null) return;
    for (final pair in [
      ('Roboto', 'roboto-regular.ttf'),
      ('MaterialIcons', 'materialicons-regular.otf'),
      ('serif', 'roboto-regular.ttf'),
    ]) {
      final loader = FontLoader(pair.$1)..addFont(
        Future.value(
          ByteData.sublistView(await File('$fonts/${pair.$2}').readAsBytes()),
        ),
      );
      await loader.load();
    }
  });
  test('four contiguous coastal bands, sparse landmarks, future scale', () {
    expect(schedule.bands.map((b) => (b.first, b.last)).toList(), [
      (1, 20),
      (21, 50),
      (51, 75),
      (76, 100),
    ]);
    for (var n = 1; n <= 100; n++) {
      expect(schedule.themeForOrdinal(n).scenery, JourneyScenery.coast);
      final frame = schedule.transitionForOrdinal(n);
      expect(frame.mix, inInclusiveRange(0, 1));
      expect(
        frame.to.readability.resolve().passesAll(frame.to.readability.samples),
        isTrue,
      );
      final bg = Color.lerp(frame.top, frame.bottom, .5)!;
      expect(contrast(const Color(0xFFD9C79A), bg), greaterThanOrEqualTo(3));
    }
    for (final n in [1, 20, 50, 75, 100]) {
      expect(schedule.landmarkForOrdinal(n), isNotNull);
    }
    expect(schedule.transitionForOrdinal(101).from.id, 'fener_beacon_v1');
    expect(schedule.transitionForOrdinal(101).mix, .1);
    expect(schedule.themeForOrdinal(150).scenery, JourneyScenery.forest);
    expect(schedule.themeForOrdinal(250).scenery, JourneyScenery.sky);
    expect(schedule.bands.length, 4);
    schedule.themeForOrdinal(15000);
    expect(
      () => JourneyThemeSchedule(
        themes: schedule.themes,
        bands: [
          JourneyThemeBand(1, 20, schedule.themes.first),
          JourneyThemeBand(22, 50, schedule.themes.first),
        ],
      ),
      throwsArgumentError,
    );
  });
  test(
    'actual gameplay plates fail closed across all cell states and biomes',
    () {
      for (final n in [1, 10, 20, 31, 40, 50, 75, 100, 150, 250, 350]) {
        final presentation = JourneyGameplayVisual.forOrdinal(n);
        final skin = presentation.skin;
        expect(skin.gridIdleAsset, isNull);
        expect(contrast(skin.accentColor, skin.foundSurfaceColor),
            greaterThanOrEqualTo(4.5));
        expect(skin.gridSelectedAsset, isNull);
        for (final plate in [
          skin.gridIdleColor,
          skin.gridSelectedColor,
          skin.gridFoundColor,
          skin.gridErrorColor,
          skin.targetSurfaceColor,
          skin.bonusSurfaceColor,
          skin.foundSurfaceColor,
        ]) {
          expect(plate.a, 1);
          expect(
            contrast(skin.gridTextColor, plate),
            greaterThanOrEqualTo(4.5),
          );
        }
      }
    },
  );
  test('edge art exclusion never enters geometry hitboxes', () {
    const geometry = WordHuntJourneyGeometry();
    for (final width in [360.0, 412.0]) {
      for (var n = 1; n <= 101; n++) {
        final hit = geometry.globalHitRect(n, width);
        expect(hit.left, greaterThan(JourneyBackgroundPainter.edgeArtWidth));
        expect(
          hit.right,
          lessThan(width - JourneyBackgroundPainter.edgeArtWidth),
        );
        expect(hit.width, closeTo(68, 1e-9));
        expect(hit.height, closeTo(68, 1e-9));
      }
    }
  });
  for (final viewport in [const Size(360, 800), const Size(412, 915)]) {
    testWidgets('actual Journey gameplay readable proof $viewport', (
      tester,
    ) async {
      proof.size(tester, viewport);
      final level = WordHuntStarterContent.baslangicLimani.levels.first;
      final presentation = JourneyGameplayVisual.forOrdinal(1);
      await tester.pumpWidget(const MaterialApp(home: Scaffold()));
      final context = tester.element(find.byType(Scaffold));
      final image = AssetImage(presentation.scene.assetPath!);
      await tester.runAsync(() async {
        await image.evict();
        await precacheImage(
          image,
          context,
          onError: (error, stack) => fail('Gameplay raster failed: $error'),
        );
      });
      await tester.pumpWidget(
        RepaintBoundary(
          key: const Key('visual_capture'),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(fontFamily: 'Roboto'),
            home: WordHuntLevelProductionScreen(
              level: level,
              infoCards: WordHuntStarterContent.infoCards,
              presentation: presentation,
              routeTitle: 'Kelime Avı',
              deferCompletionDialog: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('word_hunt_production_cell_0_0')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
      expect(
        find.byKey(const ValueKey('word_hunt_scene_ready_fener_shore_v1')),
        findsOneWidget,
      );
      final name = 'fener_gameplay_${viewport.width.toInt()}x${viewport.height.toInt()}';
      final initial = await proof.capture(tester, name, viewport);
      expect(await proof.capture(tester, name, viewport), initial);
      final path = canonicalPath(level, level.targetWords.first);
      Offset point(int index) {
        final cell = path[index];
        return tester.getCenter(find.byKey(
          Key('word_hunt_production_cell_${cell.row}_${cell.column}'),
        ));
      }
      final gesture = await tester.startGesture(point(0));
      await gesture.moveTo(point(path.length - 1));
      await tester.pump();
      final selected = await proof.capture(tester, '${name}_selected', viewport);
      expect(selected, isNot(initial));
      await gesture.up();
      await tester.pumpAndSettle();
      final found = await proof.capture(tester, '${name}_found', viewport);
      expect(found, isNot(selected));
      for (final word in level.targetWords.skip(1)) {
        await gameplay.drag(tester, canonicalPath(level, word));
      }
      await tester.pumpAndSettle();
      final finish = find.byKey(const Key('word_hunt_production_finish'));
      expect(finish, findsOneWidget);
      await proof.capture(tester, '${name}_finish_ready', viewport);
      await tester.pumpWidget(const SizedBox());
    });
    testWidgets('Installed Journey artwork and bounded resources $viewport', (
      tester,
    ) async {
      proof.size(tester, viewport);
      final controller = WordHuntJourneyMapController();
      // Seed normal Flutter image caching so screenshots represent fully
      // decoded art and their pixel comparisons are deterministic.
      await tester.pumpWidget(const MaterialApp(home: Scaffold()));
      final context = tester.element(find.byType(Scaffold));
      await tester.runAsync(() async {
        for (final asset in JourneyArtRegistry.production.assets) {
          await precacheImage(
            ResizeImage(
              AssetImage(asset.path),
              width: 768,
              height: 1024,
              policy: ResizeImagePolicy.fit,
              allowUpscaling: false,
            ),
            context,
          );
        }
      });
      await tester.pumpWidget(
        RepaintBoundary(
          key: const Key('visual_capture'),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(fontFamily: 'Roboto'),
            home: WordHuntInfiniteJourneyMapScreen(
              publishedLevelCount: 15000,
              themeSchedule: schedule,
              controller: controller,
              stateForOrdinal:
                  (n) => WordHuntJourneyNodePresentation(
                    n % 4 == 0
                        ? WordHuntJourneyNodeState.locked
                        : n % 4 == 1
                        ? WordHuntJourneyNodeState.current
                        : WordHuntJourneyNodeState.values[2 + n % 3],
                    challenge: n % 20 == 0,
                  ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      for (final n in [
        1, 20, 21, 50, 51, 75, 76, 100, 101, 150, 200, 250, 300, 301, 350, 400, 401, 500, 1000, 2500, 5000, 10000, 15000,
      ]) {
        controller.jumpToLevel(n);
        await tester.pumpAndSettle();
        expect(
          tester.getSize(find.byKey(Key('word_hunt_journey_level_$n'))),
          const Size(68, 68),
        );
        expect(
          find.byType(JourneyChunkBackground).evaluate().length,
          lessThanOrEqualTo(3),
        );
        expect(
          find.byKey(const ValueKey('journey_art_missing_fallback')),
          findsNothing,
        );
        expect(
          find.byKey(const ValueKey('journey_art_raster_active')),
          findsWidgets,
        );
        final mounted = tester
            .widgetList<CustomPaint>(find.byType(CustomPaint))
            .map((widget) => widget.painter)
            .whereType<JourneyRasterPainter>()
            .expand((painter) => painter.images.keys)
            .toSet();
        expect(mounted.length, lessThanOrEqualTo(JourneyRasterBackground.maxResources));
        expect(
          mounted.where((path) => path.endsWith('/base.webp')).length,
          lessThanOrEqualTo(JourneyRasterBackground.maxBaseResources),
        );
        final expected = JourneyArtRegistry.production[schedule.themeForOrdinal(n).id]!;
        expect(mounted, contains(expected.baseAtmosphere.path));
        expect(mounted, contains(expected.worldBackdrop!.path));
        final landmark = expected.landmarkAssets[n];
        if (landmark != null) expect(mounted, contains(landmark.path));
        expect(tester.takeException(), isNull);
        final name =
            'journey_${viewport.width.toInt()}x${viewport.height.toInt()}_L$n';
        final pixels = await proof.capture(tester, name, viewport);
        expect(await proof.capture(tester, name, viewport), pixels);
      }
    });
  }
}
