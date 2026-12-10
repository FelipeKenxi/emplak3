import 'package:emplake/game/daily_challenge_description.dart';
import 'package:emplake/l10n/app_localizations_en.dart';
import 'package:emplake/l10n/app_localizations_pt.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('builds a localized description from operator restrictions', () {
    final description = buildLocalizedDailyChallengeDescription(
      restrictions: {'+': 2, '*': 0},
      localizations: AppLocalizationsEn(),
      fallbackDescription: 'Use duas vezes + e não use *',
      actualCounts: {'+': 1},
    );

    expect(
      description,
      'Challenge restriction: use exactly 2 "+" (you used 1).\n'
      'Challenge restriction: "*" is not allowed (used 0 times).',
    );
    expect(description, isNot(contains('Use duas vezes')));
  });

  test(
    'preserves the Portuguese description when there are no restrictions',
    () {
      const description = 'Descrição do desafio';

      expect(
        buildLocalizedDailyChallengeDescription(
          restrictions: const {},
          localizations: AppLocalizationsPt(),
          fallbackDescription: description,
        ),
        description,
      );
    },
  );
}
