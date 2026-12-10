// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'Wersja beta';

  @override
  String get groupMembersTitle => 'Członkowie grupy:';

  @override
  String get copyrightNotice =>
      'Projekt oparty na programie Emplake. Wszelkie prawa zastrzeżone dla Waltera Alexandre Carnielliego.';

  @override
  String get languageLabel => 'Język';

  @override
  String get playerName => 'Gracz';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get close => 'Zamknij';

  @override
  String get appearance => 'Wygląd';

  @override
  String get systemTheme => 'Domyślny urządzenia';

  @override
  String get lightTheme => 'Jasny';

  @override
  String get darkTheme => 'Ciemny';

  @override
  String get textSection => 'Tekst';

  @override
  String get textFont => 'Czcionka tekstu';

  @override
  String get fontSystem => 'Domyślna systemowa';

  @override
  String get fontSansSerif => 'Bezszeryfowa';

  @override
  String get fontSerif => 'Szeryfowa';

  @override
  String get fontMonospace => 'O stałej szerokości';

  @override
  String get textSize => 'Rozmiar tekstu';

  @override
  String get textExample => 'Przykładowy tekst';

  @override
  String get appColor => 'Kolor aplikacji';

  @override
  String get seedColorHint =>
      'Wybierz kolor bazowy, aby wygenerować paletę motywu.';

  @override
  String get preview => 'Podgląd';

  @override
  String get changesImmediate => 'Zmiany są stosowane natychmiast.';

  @override
  String get justNow => 'Przed chwilą';

  @override
  String historyLoadError(String error) {
    return 'Nie udało się wczytać historii: $error';
  }

  @override
  String get profileHelpText =>
      'Tutaj możesz zobaczyć wszystkie równania rozwiązane na Twoim koncie.';

  @override
  String get leftSide => 'lewą';

  @override
  String get rightSide => 'prawą';

  @override
  String selectEquationSide(String side) {
    return 'Wybierz $side stronę równania';
  }

  @override
  String addOperator(String operator) {
    return 'Dodaj $operator';
  }

  @override
  String get powerOperator => 'potęgowanie';

  @override
  String get moduloOperator => 'wartość bezwzględna';

  @override
  String get floorOperator => 'podłoga';

  @override
  String get ceilingOperator => 'sufit';

  @override
  String helloPlayer(String name) {
    return 'Cześć, $name!';
  }

  @override
  String get tapToViewHistory =>
      'Dotknij tutaj, aby zobaczyć historię swoich rozwiązań.';

  @override
  String get yourScores => 'Twoje wyniki';

  @override
  String get points => 'pkt';

  @override
  String get chooseDifficulty => 'Wybierz poziom trudności';

  @override
  String startWithDifficulty(String difficulty) {
    return 'Start • $difficulty';
  }

  @override
  String get diffEasy => 'Łatwy';

  @override
  String get diffIntermediate => 'Średni';

  @override
  String get diffAdvanced => 'Zaawansowany';

  @override
  String get diffHard => 'Trudny';

  @override
  String get descEasy => 'Wszystkie operatory dostępne.';

  @override
  String get descIntermediate => 'Zawiera potęgi, pierwiastki i silnię.';

  @override
  String get descAdvanced => 'Mniejszy zestaw operatorów.';

  @override
  String get descHard => 'Tylko podstawowe działania.';

  @override
  String get help => 'Pomoc';

  @override
  String get settings => 'Ustawienia';

  @override
  String get understood => 'Rozumiem';

  @override
  String get difficultyHelpText =>
      'Wybierz poziom trudności i dotknij Start, aby rozpocząć nowe wyzwanie. Dotknij swojego imienia na górze, aby zobaczyć profil i historię rozwiązań.';

  @override
  String get backToDifficulties => 'Powrót do poziomów trudności';

  @override
  String get profileAndHistory => 'Profil i historia';

  @override
  String get tapToAdd => 'Dotknij, aby dodać';

  @override
  String get tapToSelect => 'Dotknij, aby wybrać';

  @override
  String get verifyEquation => 'Sprawdź równanie';

  @override
  String get undoLast => 'Cofnij ostatni element';

  @override
  String get skipPuzzle => 'Pomiń wyzwanie';

  @override
  String get howToPlay => 'Jak grać';

  @override
  String get gameHelpText =>
      'Liczby i znak równości są już ustawione. Przeciągnij operatory z palety w luki między liczbami, aby zbudować wyrażenie po każdej ze stron.\n\nPo zakończeniu dotknij Sprawdź. Dostępne operatory zależą od poziomu trudności. Dla wartości bezwzględnej użyj | przed i po wyrażeniu; dla podłogi i sufitu użyj ⌊…⌋ oraz ⌈…⌉.';

  @override
  String get latexRepresentation => 'Zapis LaTeX';

  @override
  String get useAllFourNumbers =>
      'Użyj wszystkich czterech liczb przed sprawdzeniem równania.';

  @override
  String get fillBothSides => 'Wypełnij obie strony równania.';

  @override
  String equationMismatch(String left, String right) {
    return 'Równość nie zachodzi: $left ≠ $right.';
  }

  @override
  String get equationCorrect => 'Poprawnie! Znaleziono prawidłową równość.';

  @override
  String get outOfRange => 'Wyrażenie daje wynik spoza dozwolonego zakresu.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'Operator „$operator” nie jest dostępny na poziomie $difficulty.';
  }

  @override
  String get useProvidedNumbersOnly =>
      'Używaj wyłącznie liczb podanych w wyzwaniu.';

  @override
  String get useEachNumberOnce =>
      'Musisz użyć każdej z czterech liczb dokładnie raz.';

  @override
  String get noExtraNumbers =>
      'Użyj każdej podanej liczby dokładnie raz, bez dodawania innych liczb.';

  @override
  String unrecognizedChar(String char) {
    return 'Nierozpoznany znak: „$char”.';
  }

  @override
  String get enterMathExpression => 'Wprowadź wyrażenie matematyczne.';

  @override
  String get negativeSqrt =>
      'Nie można obliczyć rzeczywistego pierwiastka kwadratowego z liczby ujemnej.';

  @override
  String get invalidFactorial =>
      'Silnię można stosować tylko do nieujemnych liczb całkowitych.';

  @override
  String get factorialTooLarge => 'Wynik silni jest zbyt duży dla tej gry.';

  @override
  String get divisionByZero => 'Dzielenie przez zero jest niedozwolone.';

  @override
  String integerDivisionOnly(String difficulty) {
    return 'Na poziomie $difficulty każde dzielenie musi dawać liczbę całkowitą.';
  }

  @override
  String get notFiniteResult =>
      'Działanie nie daje skończonej liczby rzeczywistej.';

  @override
  String unexpectedToken(String token) {
    return 'Nieoczekiwany symbol: „$token”.';
  }

  @override
  String get incompleteExpression =>
      'Wyrażenie zakończyło się przed ukończeniem.';

  @override
  String expectedNumberOrParen(String token) {
    return 'Oczekiwano liczby lub „(”, ale znaleziono „$token”.';
  }

  @override
  String expectedToken(String expected) {
    return 'Oczekiwano „$expected”.';
  }

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get solvedSolutions => 'Rozwiązane zadania';

  @override
  String get noSolutionsYet => 'Nie rozwiązano jeszcze żadnych wyzwań.';

  @override
  String get completePuzzlePrompt =>
      'Ułóż równanie w grze, aby zapisać je tutaj!';

  @override
  String numbersLabel(String numbers) {
    return 'Liczby: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return 'Rozwiązano $date';
  }

  @override
  String get saveSolutionError =>
      'Nie udało się zapisać wyniku w chmurze. Sprawdź połączenie.';

  @override
  String get selectLanguage => 'Wybierz język';

  @override
  String get whatsNewTitle => 'Nowości w wersji 0.3';

  @override
  String get whatsNewEquationDiffTitle => 'Trudność równań';

  @override
  String get whatsNewEquationDiffDesc =>
      'Wybierz poziom trudności łamigłówek (tryby Zaawansowany i Trudny nie mają tej opcji).';

  @override
  String get whatsNewDragDropTitle => 'Przeciąganie lub dotykanie operatorów';

  @override
  String get whatsNewDragDropDesc =>
      'Teraz możesz przeciągać operatory bezpośrednio do równania oprócz ich dotykania.';

  @override
  String get whatsNewScrollViewTitle => 'Przewijany widok równania';

  @override
  String get whatsNewScrollViewDesc =>
      'Zaktualizowano widok równania, umożliwiając przewijanie w poziomie, gdy stanie się zbyt szerokie.';

  @override
  String get whatsNewDailyTitle => 'Codzienne wyzwanie';

  @override
  String get whatsNewDailyDesc =>
      'Dodano codzienne wyzwanie ze specjalnymi ograniczeniami operatorów.';

  @override
  String get gotIt => 'Rozumiem!';

  @override
  String get hintApplied =>
      'Zastosowano podpowiedź! To zadanie jest teraz warte połowę punktów.';

  @override
  String get dailyChallengeCompleted => 'Codzienne wyzwanie ukończone!';

  @override
  String get puzzleLoadError => 'Nie udało się wczytać wyzwania.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'Trudność równania $rank';
  }

  @override
  String get hintTooltip => 'Podpowiedź (zmniejsza punkty o połowę)';

  @override
  String get hintLabel => 'Podpowiedź';

  @override
  String get tapToRemove => 'Dotknij, aby usunąć';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'Trudność łamigłówki ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'Wybierz, czy łamigłówki mają dostosowywać się do Twojego wyniku, czy mieć stały poziom.';

  @override
  String get dynamicSelection => 'Wybór domyślny (dynamiczny)';

  @override
  String get dynamicSelectionDescription =>
      'Automatycznie dostosowuje trudność łamigłówek do Twoich punktów.';

  @override
  String get manualSelection => 'Wybór ręczny';

  @override
  String get manualSelectionDescription =>
      'Wybierz dokładnie ten poziom rozwiązań, który chcesz ćwiczyć.';

  @override
  String get continueToGame => 'Przejdź do gry';

  @override
  String get rankingTop10 => 'Ranking Top 10';

  @override
  String get viewRanking => 'Zobacz ranking';

  @override
  String get rankingTitle => 'Top 10 • Ranking';

  @override
  String rankingLoadError(String error) {
    return 'Nie udało się wczytać rankingu: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return 'Żaden gracz nie zdobył jeszcze punktów na poziomie $difficulty.';
  }

  @override
  String get youLabel => 'Ty';

  @override
  String yourPosition(int rank, int score) {
    return 'Twoja pozycja: #$rank ($score pkt)';
  }

  @override
  String get noScoreInDifficulty =>
      'Nie masz jeszcze punktów na tym poziomie trudności.';

  @override
  String get dailyChallenge => 'Codzienne wyzwanie';

  @override
  String get completed => 'Ukończono';

  @override
  String get playDailyChallengeAgain => 'Zagraj ponownie w codzienne wyzwanie';

  @override
  String get playDailyChallenge => 'Zagraj w codzienne wyzwanie';

  @override
  String get tierEasy => 'Łatwy (Poziom 1–6)';

  @override
  String get tierIntermediate => 'Średni (Poziom 7–11)';

  @override
  String get tierHard => 'Trudny (Poziom 12–15)';

  @override
  String get tierVeryHard => 'Bardzo trudny (Poziom 16–17)';

  @override
  String get tierExtreme => 'Ekstremalny (Dowolne wyzwanie)';

  @override
  String get playerFallback => 'Gracz';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'Ograniczenie wyzwania: operator „$operator” jest niedozwolony (użyto $actual razy).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'Ograniczenie wyzwania: użyj dokładnie $expected razy „$operator” (użyto $actual).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'Nieznany operator jednoargumentowy: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'Nieznany operator dwuargumentowy: $operator.';
  }
}
