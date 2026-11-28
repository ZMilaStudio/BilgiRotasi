import 'word_hunt_kristal_content.dart';
import 'word_hunt_models.dart';
import 'word_hunt_starter_content.dart';

// Reviewed legacy payloads with exact-one answer paths and no overlap with
// the starter corpus. Exclude local L4 (repeated RENK) and L10 (route final).
const _kristalOrdinals = [1, 2, 3, 5, 6, 7, 8, 9];

/// Append-only global publication order. Legacy routes retain their local
/// ordinals and objects. No map, save or navigation edits are required.
final productionJourneyPayloads = List<WordHuntLevelDefinition>.unmodifiable([
  ...WordHuntStarterContent.baslangicLimani.levels,
  for (final (offset, sourceOrdinal) in _kristalOrdinals.indexed)
    _withJourneyOrdinal(
      WordHuntKristalContent.kristalVadisi.levels[sourceOrdinal - 1],
      WordHuntStarterContent.baslangicLimani.levels.length + offset + 1,
    ),
]);

const productionJourneyInfoCards = <WordHuntInfoCard>[
  ...WordHuntStarterContent.infoCards,
  ...WordHuntKristalContent.infoCards,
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
