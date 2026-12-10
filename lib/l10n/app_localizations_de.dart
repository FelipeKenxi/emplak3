// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'Beta-Version';

  @override
  String get groupMembersTitle => 'Gruppenmitglieder:';

  @override
  String get copyrightNotice =>
      'Projekt basierend auf dem Programm Emplake. Alle Rechte vorbehalten für Walter Alexandre Carnielli.';

  @override
  String get languageLabel => 'Sprache';

  @override
  String get playerName => 'Spieler';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get close => 'Schließen';

  @override
  String get appearance => 'Darstellung';

  @override
  String get systemTheme => 'Gerätestandard';

  @override
  String get lightTheme => 'Hell';

  @override
  String get darkTheme => 'Dunkel';

  @override
  String get textSection => 'Text';

  @override
  String get textFont => 'Schriftart';

  @override
  String get fontSystem => 'Systemstandard';

  @override
  String get fontSansSerif => 'Sans-serif';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMonospace => 'Monospace';

  @override
  String get textSize => 'Textgröße';

  @override
  String get textExample => 'Beispieltext';

  @override
  String get appColor => 'App-Farbe';

  @override
  String get seedColorHint =>
      'Wähle eine Startfarbe aus, um die Themenpalette zu generieren.';

  @override
  String get preview => 'Vorschau';

  @override
  String get changesImmediate => 'Änderungen werden sofort übernommen.';

  @override
  String get justNow => 'Gerade eben';

  @override
  String historyLoadError(String error) {
    return 'Verlauf konnte nicht geladen werden: $error';
  }

  @override
  String get profileHelpText =>
      'Hier siehst du alle Gleichungen, die du in deinem Konto gelöst hast.';

  @override
  String get leftSide => 'linke';

  @override
  String get rightSide => 'rechte';

  @override
  String selectEquationSide(String side) {
    return 'Wähle die $side Seite der Gleichung';
  }

  @override
  String addOperator(String operator) {
    return '$operator hinzufügen';
  }

  @override
  String get powerOperator => 'Potenz';

  @override
  String get moduloOperator => 'Modulo';

  @override
  String get floorOperator => 'Abrundung';

  @override
  String get ceilingOperator => 'Aufrundung';

  @override
  String helloPlayer(String name) {
    return 'Hallo, $name!';
  }

  @override
  String get tapToViewHistory =>
      'Tippe hier, um deinen Lösungsverlauf anzuzeigen.';

  @override
  String get yourScores => 'Deine Punktzahlen';

  @override
  String get points => 'Punkte';

  @override
  String get chooseDifficulty => 'Wähle eine Schwierigkeitsstufe';

  @override
  String startWithDifficulty(String difficulty) {
    return 'Start • $difficulty';
  }

  @override
  String get diffEasy => 'Einfach';

  @override
  String get diffIntermediate => 'Mittel';

  @override
  String get diffAdvanced => 'Fortgeschritten';

  @override
  String get diffHard => 'Schwer';

  @override
  String get descEasy => 'Alle Operatoren verfügbar.';

  @override
  String get descIntermediate => 'Beinhaltet Potenzen, Wurzeln und Fakultät.';

  @override
  String get descAdvanced => 'Eine kleinere Auswahl an Operatoren.';

  @override
  String get descHard => 'Nur grundlegende Operationen.';

  @override
  String get help => 'Hilfe';

  @override
  String get settings => 'Einstellungen';

  @override
  String get understood => 'Verstanden';

  @override
  String get difficultyHelpText =>
      'Wähle eine Schwierigkeitsstufe und tippe auf Start, um eine neue Herausforderung zu beginnen. Tippe oben auf deinen Namen, um dein Profil und deinen Lösungsverlauf anzuzeigen.';

  @override
  String get backToDifficulties => 'Zurück zu den Schwierigkeitsstufen';

  @override
  String get profileAndHistory => 'Profil & Verlauf';

  @override
  String get tapToAdd => 'Zum Hinzufügen tippen';

  @override
  String get tapToSelect => 'Zum Auswählen tippen';

  @override
  String get verifyEquation => 'Gleichung überprüfen';

  @override
  String get undoLast => 'Letztes Element rückgängig machen';

  @override
  String get skipPuzzle => 'Herausforderung überspringen';

  @override
  String get howToPlay => 'Spielanleitung';

  @override
  String get gameHelpText =>
      'Die Zahlen und das Gleichheitszeichen sind bereits positioniert. Ziehe Operatoren aus der Palette in die Lücken zwischen den Zahlen, um auf jeder Seite einen Ausdruck zu bilden.\n\nTippe nach Fertigstellung auf Überprüfen. Verfügbare Operatoren variieren je nach Schwierigkeitsgrad. Verwende für den Betrag | vor und nach dem Ausdruck sowie ⌊…⌋ und ⌈…⌉ für Ab- und Aufrundung.';

  @override
  String get latexRepresentation => 'LaTeX-Darstellung';

  @override
  String get useAllFourNumbers =>
      'Verwende alle vier Zahlen, bevor du die Gleichung überprüfst.';

  @override
  String get fillBothSides => 'Fülle beide Seiten der Gleichung aus.';

  @override
  String equationMismatch(String left, String right) {
    return 'Die Gleichung stimmt nicht: $left ≠ $right.';
  }

  @override
  String get equationCorrect =>
      'Richtig! Du hast eine gültige Gleichung gefunden.';

  @override
  String get outOfRange =>
      'Der Ausdruck liefert einen Wert außerhalb des zulässigen Bereichs.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'Der Operator „$operator“ ist auf der Stufe $difficulty nicht verfügbar.';
  }

  @override
  String get useProvidedNumbersOnly =>
      'Verwende nur die von der Herausforderung bereitgestellten Zahlen.';

  @override
  String get useEachNumberOnce =>
      'Du musst jede der vier Zahlen genau einmal verwenden.';

  @override
  String get noExtraNumbers =>
      'Verwende jede bereitgestellte Zahl genau einmal, ohne weitere Zahlen hinzuzufügen.';

  @override
  String unrecognizedChar(String char) {
    return 'Unbekanntes Zeichen: „$char“.';
  }

  @override
  String get enterMathExpression => 'Gib einen mathematischen Ausdruck ein.';

  @override
  String get negativeSqrt =>
      'Reelle Quadratwurzel einer negativen Zahl kann nicht berechnet werden.';

  @override
  String get invalidFactorial =>
      'Fakultät kann nur auf nicht negative ganze Zahlen angewendet werden.';

  @override
  String get factorialTooLarge =>
      'Das Fakultätsergebnis ist für dieses Spiel zu groß.';

  @override
  String get divisionByZero => 'Division durch Null ist nicht zulässig.';

  @override
  String integerDivisionOnly(String difficulty) {
    return 'Auf Schwierigkeitsstufe $difficulty muss jede Division eine ganze Zahl ergeben.';
  }

  @override
  String get notFiniteResult =>
      'Die Operation liefert keine endliche reelle Zahl.';

  @override
  String unexpectedToken(String token) {
    return 'Unerwartetes Zeichen: „$token“.';
  }

  @override
  String get incompleteExpression =>
      'Der Ausdruck wurde vor der Vollständigkeit beendet.';

  @override
  String expectedNumberOrParen(String token) {
    return 'Eine Zahl oder „(“ erwartet, aber „$token“ gefunden.';
  }

  @override
  String expectedToken(String expected) {
    return '„$expected“ erwartet.';
  }

  @override
  String get signOut => 'Abmelden';

  @override
  String get solvedSolutions => 'Gelöste Aufgaben';

  @override
  String get noSolutionsYet => 'Du hast noch keine Herausforderungen gelöst.';

  @override
  String get completePuzzlePrompt =>
      'Vervollständige eine Gleichung im Spiel, um sie hier aufzuzeichnen!';

  @override
  String numbersLabel(String numbers) {
    return 'Zahlen: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return 'Gelöst am $date';
  }

  @override
  String get saveSolutionError =>
      'Deine Punktzahl konnte nicht in der Cloud gespeichert werden. Überprüfe deine Verbindung.';

  @override
  String get selectLanguage => 'Sprache auswählen';

  @override
  String get whatsNewTitle => 'Was ist neu in v0.3';

  @override
  String get whatsNewEquationDiffTitle => 'Gleichungsschwierigkeit';

  @override
  String get whatsNewEquationDiffDesc =>
      'Wähle die Schwierigkeit der Rätsel (Modi „Fortgeschritten“ und „Schwer“ haben diese Option nicht).';

  @override
  String get whatsNewDragDropTitle => 'Operatoren ziehen oder antippen';

  @override
  String get whatsNewDragDropDesc =>
      'Du kannst Operatoren jetzt zusätzlich zum Antippen direkt in die Gleichung ziehen.';

  @override
  String get whatsNewScrollViewTitle => 'Scrollbare Gleichungsansicht';

  @override
  String get whatsNewScrollViewDesc =>
      'Aktualisierte Gleichungsanzeige, die horizontal scrollt, wenn sie zu breit wird.';

  @override
  String get whatsNewDailyTitle => 'Tägliche Herausforderung';

  @override
  String get whatsNewDailyDesc =>
      'Tägliche Herausforderung mit spezifischen Operator-Einschränkungen hinzugefügt.';

  @override
  String get gotIt => 'Verstanden!';

  @override
  String get hintApplied =>
      'Hinweis angewendet! Dieses Rätsel bringt jetzt nur noch die Hälfte der Punkte.';

  @override
  String get dailyChallengeCompleted =>
      'Tägliche Herausforderung abgeschlossen!';

  @override
  String get puzzleLoadError =>
      'Die Herausforderung konnte nicht geladen werden.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'Gleichungsschwierigkeit $rank';
  }

  @override
  String get hintTooltip => 'Hinweis (halbiert die Punkte)';

  @override
  String get hintLabel => 'Hinweis';

  @override
  String get tapToRemove => 'Zum Entfernen antippen';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'Rätselschwierigkeit ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'Wähle, ob Rätsel mit deiner Punktzahl skalieren oder ein bestimmtes Level festlegen sollen.';

  @override
  String get dynamicSelection => 'Standardauswahl (dynamisch)';

  @override
  String get dynamicSelectionDescription =>
      'Passt die Rätselschwierigkeit automatisch an deine Punkte an.';

  @override
  String get manualSelection => 'Manuelle Auswahl';

  @override
  String get manualSelectionDescription =>
      'Wähle genau aus, welches Lösungslevel du üben möchtest.';

  @override
  String get continueToGame => 'Weiter zum Spiel';

  @override
  String get rankingTop10 => 'Top-10-Rangliste';

  @override
  String get viewRanking => 'Rangliste anzeigen';

  @override
  String get rankingTitle => 'Top 10 • Rangliste';

  @override
  String rankingLoadError(String error) {
    return 'Rangliste konnte nicht geladen werden: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return 'Noch kein Spieler hat Punkte in $difficulty erzielt.';
  }

  @override
  String get youLabel => 'Du';

  @override
  String yourPosition(int rank, int score) {
    return 'Deine Position: #$rank ($score Pkt.)';
  }

  @override
  String get noScoreInDifficulty =>
      'Du hast in diesem Schwierigkeitsgrad noch keine Punkte erzielt.';

  @override
  String get dailyChallenge => 'Tägliche Herausforderung';

  @override
  String get completed => 'Abgeschlossen';

  @override
  String get playDailyChallengeAgain =>
      'Tägliche Herausforderung nochmals spielen';

  @override
  String get playDailyChallenge => 'Tägliche Herausforderung spielen';

  @override
  String get tierEasy => 'Leicht (Stufe 1–6)';

  @override
  String get tierIntermediate => 'Mittel (Stufe 7–11)';

  @override
  String get tierHard => 'Schwer (Stufe 12–15)';

  @override
  String get tierVeryHard => 'Sehr schwer (Stufe 16–17)';

  @override
  String get tierExtreme => 'Extrem (Freie Herausforderung)';

  @override
  String get playerFallback => 'Spieler';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'Herausellungs-Einschränkung: „$operator“ ist nicht erlaubt ($actual-mal verwendet).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'Herausforderungsbeschränkung: Verwenden Sie genau $expected „$operator“ (Sie haben $actual verwendet).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'Unbekannter unärer Operator: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'Unbekannter binärer Operator: $operator.';
  }
}
