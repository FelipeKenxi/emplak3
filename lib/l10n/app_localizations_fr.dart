// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'Version bêta';

  @override
  String get groupMembersTitle => 'Membres du groupe :';

  @override
  String get copyrightNotice =>
      'Projet basé sur le programme Emplake. Tous droits réservés à Walter Alexandre Carnielli.';

  @override
  String get languageLabel => 'Langue';

  @override
  String get playerName => 'Joueur';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get close => 'Fermer';

  @override
  String get appearance => 'Apparence';

  @override
  String get systemTheme => 'Par défaut du système';

  @override
  String get lightTheme => 'Clair';

  @override
  String get darkTheme => 'Sombre';

  @override
  String get textSection => 'Texte';

  @override
  String get textFont => 'Police de texte';

  @override
  String get fontSystem => 'Par défaut du système';

  @override
  String get fontSansSerif => 'Sans empattement';

  @override
  String get fontSerif => 'Avec empattement';

  @override
  String get fontMonospace => 'Monospace';

  @override
  String get textSize => 'Taille du texte';

  @override
  String get textExample => 'Exemple de texte';

  @override
  String get appColor => 'Couleur de l\'application';

  @override
  String get seedColorHint =>
      'Choisissez une couleur de base pour générer la palette du thème.';

  @override
  String get preview => 'Aperçu';

  @override
  String get changesImmediate =>
      'Les modifications sont appliquées immédiatement.';

  @override
  String get justNow => 'À l\'instant';

  @override
  String historyLoadError(String error) {
    return 'Impossible de charger l\'historique : $error';
  }

  @override
  String get profileHelpText =>
      'Vous pouvez voir ici toutes les équations que vous avez résolues dans votre compte.';

  @override
  String get leftSide => 'gauche';

  @override
  String get rightSide => 'droit';

  @override
  String selectEquationSide(String side) {
    return 'Sélectionnez le côté $side de l\'équation';
  }

  @override
  String addOperator(String operator) {
    return 'Ajouter $operator';
  }

  @override
  String get powerOperator => 'puissance';

  @override
  String get moduloOperator => 'modulo';

  @override
  String get floorOperator => 'partie entière inférieure';

  @override
  String get ceilingOperator => 'partie entière supérieure';

  @override
  String helloPlayer(String name) {
    return 'Bonjour, $name !';
  }

  @override
  String get tapToViewHistory =>
      'Appuyez ici pour afficher votre historique de solutions.';

  @override
  String get yourScores => 'Vos scores';

  @override
  String get points => 'points';

  @override
  String get chooseDifficulty => 'Choisissez une difficulté';

  @override
  String startWithDifficulty(String difficulty) {
    return 'Commencer • $difficulty';
  }

  @override
  String get diffEasy => 'Facile';

  @override
  String get diffIntermediate => 'Intermédiaire';

  @override
  String get diffAdvanced => 'Avancé';

  @override
  String get diffHard => 'Difficile';

  @override
  String get descEasy => 'Tous les opérateurs sont disponibles.';

  @override
  String get descIntermediate =>
      'Inclut les puissances, les racines et la factorielle.';

  @override
  String get descAdvanced => 'Un ensemble restreint d\'opérateurs.';

  @override
  String get descHard => 'Opérations de base uniquement.';

  @override
  String get help => 'Aide';

  @override
  String get settings => 'Paramètres';

  @override
  String get understood => 'Compris';

  @override
  String get difficultyHelpText =>
      'Choisissez une difficulté et appuyez sur Commencer pour lancer un nouveau défi. Appuyez sur votre nom en haut pour afficher votre profil et votre historique de solutions.';

  @override
  String get backToDifficulties => 'Retour aux difficultés';

  @override
  String get profileAndHistory => 'Profil et historique';

  @override
  String get tapToAdd => 'Appuyer pour ajouter';

  @override
  String get tapToSelect => 'Appuyer pour sélectionner';

  @override
  String get verifyEquation => 'Vérifier l\'équation';

  @override
  String get undoLast => 'Annuler le dernier élément';

  @override
  String get skipPuzzle => 'Passer le défi';

  @override
  String get howToPlay => 'Comment jouer';

  @override
  String get gameHelpText =>
      'Les nombres et le signe égal sont déjà positionnés. Glissez les opérateurs de la palette vers les espaces vides entre les nombres pour construire une expression de chaque côté.\n\nUne fois terminé, appuyez sur Vérifier. Les opérateurs disponibles varient selon la difficulté. Pour la valeur absolue, utilisez | avant et après l\'expression ; pour la partie entière inférieure et supérieure, utilisez ⌊…⌋ et ⌈…⌉.';

  @override
  String get latexRepresentation => 'Représentation LaTeX';

  @override
  String get useAllFourNumbers =>
      'Utilisez les quatre nombres avant de vérifier l\'équation.';

  @override
  String get fillBothSides => 'Remplissez les deux côtés de l\'équation.';

  @override
  String equationMismatch(String left, String right) {
    return 'L\'égalité n\'est pas vérifiée : $left ≠ $right.';
  }

  @override
  String get equationCorrect =>
      'Correct ! Vous avez trouvé une égalité valide.';

  @override
  String get outOfRange =>
      'L\'expression produit une valeur en dehors de la plage autorisée.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'L\'opérateur « $operator » n\'est pas disponible au niveau $difficulty.';
  }

  @override
  String get useProvidedNumbersOnly =>
      'Utilisez uniquement les nombres fournis par le défi.';

  @override
  String get useEachNumberOnce =>
      'Vous devez utiliser chacun des quatre nombres exactement une fois.';

  @override
  String get noExtraNumbers =>
      'Utilisez chaque nombre fourni exactement une fois, sans ajouter d\'autres nombres.';

  @override
  String unrecognizedChar(String char) {
    return 'Caractère non reconnu : « $char ».';
  }

  @override
  String get enterMathExpression => 'Entrez une expression mathématique.';

  @override
  String get negativeSqrt =>
      'Impossible de calculer la racine carrée réelle d\'un nombre négatif.';

  @override
  String get invalidFactorial =>
      'La factorielle ne peut être appliquée qu\'à des entiers non négatifs.';

  @override
  String get factorialTooLarge =>
      'Le résultat de la factorielle est trop grand pour ce jeu.';

  @override
  String get divisionByZero => 'La division par zéro n\'est pas autorisée.';

  @override
  String integerDivisionOnly(String difficulty) {
    return 'Au niveau $difficulty, chaque division doit donner un nombre entier.';
  }

  @override
  String get notFiniteResult =>
      'L\'opération ne produit pas un nombre réel fini.';

  @override
  String unexpectedToken(String token) {
    return 'Jeton inattendu : « $token ».';
  }

  @override
  String get incompleteExpression =>
      'L\'expression s\'est terminée avant d\'être complète.';

  @override
  String expectedNumberOrParen(String token) {
    return 'Un nombre ou « ( » était attendu, mais « $token » a été trouvé.';
  }

  @override
  String expectedToken(String expected) {
    return '« $expected » attendu.';
  }

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get solvedSolutions => 'Solutions résolues';

  @override
  String get noSolutionsYet => 'Vous n\'avez encore résolu aucun défi.';

  @override
  String get completePuzzlePrompt =>
      'Complétez une équation dans le jeu pour l\'enregistrer ici !';

  @override
  String numbersLabel(String numbers) {
    return 'Nombres : $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return 'Résolu le $date';
  }

  @override
  String get saveSolutionError =>
      'Impossible d\'enregistrer votre score dans le cloud. Vérifiez votre connexion.';

  @override
  String get selectLanguage => 'Sélectionner la langue';

  @override
  String get whatsNewTitle => 'Nouveautés de la v0.3';

  @override
  String get whatsNewEquationDiffTitle => 'Difficulté de l\'équation';

  @override
  String get whatsNewEquationDiffDesc =>
      'Choisissez la difficulté du casse-tête (les modes Avancé et Difficile n\'ont pas cette option).';

  @override
  String get whatsNewDragDropTitle => 'Glisser ou toucher les opérateurs';

  @override
  String get whatsNewDragDropDesc =>
      'Vous pouvez maintenant glisser les opérateurs directement dans l\'équation en plus de les toucher.';

  @override
  String get whatsNewScrollViewTitle => 'Vue d\'équation défilante';

  @override
  String get whatsNewScrollViewDesc =>
      'Affichage d\'équation mis à jour qui défile horizontalement si elle devient trop large.';

  @override
  String get whatsNewDailyTitle => 'Défi quotidien';

  @override
  String get whatsNewDailyDesc =>
      'Ajout d\'un défi quotidien avec des restrictions d\'opérateurs spécifiques.';

  @override
  String get gotIt => 'Compris !';

  @override
  String get hintApplied =>
      'Indice appliqué ! Ce casse-tête vaudra désormais moitié moins de points.';

  @override
  String get dailyChallengeCompleted => 'Défi quotidien terminé !';

  @override
  String get puzzleLoadError => 'Impossible de charger le défi.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'Difficulté de l\'équation $rank';
  }

  @override
  String get hintTooltip => 'Indice (divise les points par deux)';

  @override
  String get hintLabel => 'Indice';

  @override
  String get tapToRemove => 'Appuyer pour supprimer';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'Difficulté du casse-tête ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'Choisissez si les casse-têtes s\'adaptent à votre score ou fixent un niveau spécifique.';

  @override
  String get dynamicSelection => 'Sélection par défaut (dynamique)';

  @override
  String get dynamicSelectionDescription =>
      'Ajuste automatiquement la difficulté du casse-tête selon vos points.';

  @override
  String get manualSelection => 'Sélection manuelle';

  @override
  String get manualSelectionDescription =>
      'Choisissez exactement le niveau de solution que vous souhaitez pratiquer.';

  @override
  String get continueToGame => 'Continuer le jeu';

  @override
  String get rankingTop10 => 'Top 10 du classement';

  @override
  String get viewRanking => 'Voir le classement';

  @override
  String get rankingTitle => 'Top 10 • Classement';

  @override
  String rankingLoadError(String error) {
    return 'Impossible de charger le classement : $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return 'Aucun joueur n\'a encore marqué de points en mode $difficulty.';
  }

  @override
  String get youLabel => 'Vous';

  @override
  String yourPosition(int rank, int score) {
    return 'Votre position : #$rank ($score pts)';
  }

  @override
  String get noScoreInDifficulty =>
      'Vous n\'avez pas encore marqué de points dans cette difficulté.';

  @override
  String get dailyChallenge => 'Défi quotidien';

  @override
  String get completed => 'Terminé';

  @override
  String get playDailyChallengeAgain => 'Rejouer au défi quotidien';

  @override
  String get playDailyChallenge => 'Jouer au défi quotidien';

  @override
  String get tierEasy => 'Facile (Niveau 1–6)';

  @override
  String get tierIntermediate => 'Intermédiaire (Niveau 7–11)';

  @override
  String get tierHard => 'Difficile (Niveau 12–15)';

  @override
  String get tierVeryHard => 'Très difficile (Niveau 16–17)';

  @override
  String get tierExtreme => 'Extrême (Défi libre)';

  @override
  String get playerFallback => 'Joueur';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'Restriction du défi : « $operator » n\'est pas autorisé (utilisé $actual fois).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    String _temp0 = intl.Intl.pluralLogic(
      expected,
      locale: localeName,
      other: '$expected \"$operator\"',
      one: '1 \"$operator\"',
    );
    return 'Restriction du défi : utilisez exactement $_temp0 (vous en avez utilisé $actual).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'Opérateur unaire inconnu : $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'Opérateur binaire inconnu : $operator.';
  }
}
