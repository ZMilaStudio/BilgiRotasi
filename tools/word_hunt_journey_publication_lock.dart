import 'dart:convert';
import 'dart:io';

import 'package:word_hunt_content/word_hunt_journey_publication.dart';

void main() {
  stdout.writeln(jsonEncode({
    'schemaVersion': 1,
    'kind': 'JOURNEY_PUBLISHED_PREFIX',
    'infoCardIds': [for (final card in productionJourneyInfoCards) card.id],
    'levels': [
      for (final level in productionJourneyPayloads)
        {
          'id': level.id,
          'index': level.index,
          'type': level.type.name,
          'grid': level.grid,
          'targetWords': level.targetWords,
          'bonusWords': level.bonusWords,
          'timeLimitSeconds': level.timeLimitSeconds,
          'infoCardIds': level.infoCardIds,
          'starRules': {
            'twoStarMaxMistakes': level.starRules.twoStarMaxMistakes,
            'threeStarMaxMistakes': level.starRules.threeStarMaxMistakes,
            'twoStarMaxSeconds': level.starRules.twoStarMaxSeconds,
            'threeStarMaxSeconds': level.starRules.threeStarMaxSeconds,
          },
        },
    ],
  }));
}
