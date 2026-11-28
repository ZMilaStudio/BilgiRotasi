import 'word_hunt_gokyuzu_content.dart';
import 'word_hunt_gunes_imparatorlugu_content.dart';
import 'word_hunt_journey_editorial_payloads.dart';
import 'word_hunt_kayip_sehir_content.dart';
import 'word_hunt_kristal_content.dart';
import 'word_hunt_models.dart';
import 'word_hunt_orman2_content.dart';
import 'word_hunt_starter_content.dart';
import 'word_hunt_yeralti_kralligi_content.dart';

// Approved source boards, ordered from cliffs to ruins and sky.
// Selected boards have unique answer paths and do not repeat Journey words.
const _reviewedBatches = [
  (WordHuntKristalContent.kristalVadisi, [1, 2, 3, 5, 6, 7, 8, 9]),
  (WordHuntOrman2Content.orman2, [1, 8]),
  (WordHuntYeraltiKralligiContent.yeraltiKralligi, [1, 4, 6, 7]),
  (WordHuntKayipSehirContent.kayipSehir, [6, 7, 8, 9]),
  (WordHuntGunesImparatorluguContent.gunesImparatorlugu, [6, 7, 9]),
  (WordHuntGokyuzuContent.gokyuzuAdalari, [3]),
];

/// Append-only global publication order. Legacy routes retain their local
/// ordinals and objects. No map, save or navigation edits are required.
final productionJourneyPayloads = List<WordHuntLevelDefinition>.unmodifiable([
  ...WordHuntStarterContent.baslangicLimani.levels,
  for (final (offset, source) in _reviewedPayloads.indexed)
    _withJourneyOrdinal(
      source,
      WordHuntStarterContent.baslangicLimani.levels.length + offset + 1,
    ),
  ...journeyEditorialPayloads,
]);

final _reviewedPayloads = [
  for (final (route, ordinals) in _reviewedBatches)
    for (final ordinal in ordinals) route.levels[ordinal - 1],
];

const productionJourneyInfoCards = <WordHuntInfoCard>[
  ...WordHuntStarterContent.infoCards,
  ...WordHuntKristalContent.infoCards,
  ...WordHuntOrman2Content.infoCards,
  ...WordHuntYeraltiKralligiContent.infoCards,
  ...WordHuntKayipSehirContent.infoCards,
  ...WordHuntGunesImparatorluguContent.infoCards,
  ...WordHuntGokyuzuContent.infoCards,
];

WordHuntLevelDefinition _withJourneyOrdinal(
  WordHuntLevelDefinition source,
  int ordinal,
) => WordHuntLevelDefinition(
  id: source.id,
  routeId: source.routeId,
  index: ordinal,
  type: source.type,
  grid: source.grid,
  targetWords: source.targetWords,
  bonusWords: source.bonusWords,
  infoCardIds: source.infoCardIds,
  starRules: source.starRules,
  timeLimitSeconds: source.timeLimitSeconds,
);
