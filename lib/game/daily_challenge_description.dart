import '../l10n/app_localizations.dart';

String buildLocalizedDailyChallengeDescription({
  required Map<String, int> restrictions,
  required AppLocalizations localizations,
  required String fallbackDescription,
  Map<String, int> actualCounts = const {},
}) {
  if (restrictions.isEmpty) return fallbackDescription;

  return restrictions.entries.map((entry) {
    final actual = actualCounts[entry.key] ?? 0;
    if (entry.value == 0) {
      return localizations.restrictionOperatorForbidden(entry.key, actual);
    }
    return localizations.restrictionOperatorExact(
      entry.value,
      entry.key,
      actual,
    );
  }).join('\n');
}
