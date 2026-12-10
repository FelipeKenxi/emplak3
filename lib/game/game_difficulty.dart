import 'package:flutter_riverpod/legacy.dart';

import '../l10n/app_localizations.dart';

enum GameDifficulty { easy, intermediate, advanced, hard }

enum SolutionTier {
  easy, // 1 a 6
  intermediate, // 7 a 11
  hard, // 12 a 15
  veryHard, // 16 a 17
  extreme, // Dificílimo (sem solução listada)
}

extension SolutionTierInfo on SolutionTier {
  String localizedLabel(AppLocalizations l10n) => switch (this) {
    SolutionTier.easy => l10n.tierEasy,
    SolutionTier.intermediate => l10n.tierIntermediate,
    SolutionTier.hard => l10n.tierHard,
    SolutionTier.veryHard => l10n.tierVeryHard,
    SolutionTier.extreme => l10n.tierExtreme,
  };

  String get assetPath => switch (this) {
    SolutionTier.easy => 'assets/solucoes/solucoes_facil.json',
    SolutionTier.intermediate => 'assets/solucoes/solucoes_intermediario.json',
    SolutionTier.hard => 'assets/solucoes/solucoes_dificil.json',
    SolutionTier.veryHard => 'assets/solucoes/solucoes_muito_dificil.json',
    SolutionTier.extreme => 'assets/solucoes/solucoes_dificilimo.json',
  };
}

class SolutionSelectionConfig {
  const SolutionSelectionConfig({
    this.isDynamic = true,
    this.manualTier = SolutionTier.easy,
  });

  final bool isDynamic;
  final SolutionTier manualTier;
}

final solutionSelectionProvider = StateProvider<SolutionSelectionConfig>(
  (ref) => const SolutionSelectionConfig(),
);

extension GameDifficultyRules on GameDifficulty {
  String localizedLabel(AppLocalizations l10n) => switch (this) {
    GameDifficulty.easy => l10n.diffEasy,
    GameDifficulty.intermediate => l10n.diffIntermediate,
    GameDifficulty.advanced => l10n.diffAdvanced,
    GameDifficulty.hard => l10n.diffHard,
  };

  /// Somente o nível Fácil permite que uma divisão produza um valor fracionário.
  bool get allowsFractionalDivision => this == GameDifficulty.easy;

  /// Modos com todos os operadores abrem o overlay de seleção de soluções.
  bool get supportsSolutionOverlay =>
      this == GameDifficulty.easy || this == GameDifficulty.intermediate;

  List<String> get availableOperators => switch (this) {
    GameDifficulty.easy => const [
      '+',
      '-',
      '*',
      '/',
      '(',
      ')',
      '√',
      '∛',
      '!',
      '**',
      '|',
      '⌊',
      '⌋',
      '⌈',
      '⌉',
    ],
    GameDifficulty.intermediate => const [
      '+',
      '-',
      '*',
      '/',
      '(',
      ')',
      '√',
      '∛',
      '!',
      '**',
      '|',
    ],
    GameDifficulty.advanced => const [
      '+',
      '-',
      '*',
      '/',
      '(',
      ')',
      '√',
      '!',
      '|',
    ],
    GameDifficulty.hard => const ['+', '-', '*', '/', '(', ')', '|'],
  };

  bool allowsOperator(String operator) {
    if (operator == '(' || operator == ')') return true;
    return availableOperators.contains(operator);
  }
}
