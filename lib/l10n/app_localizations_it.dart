// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'Versione beta';

  @override
  String get groupMembersTitle => 'Membri del gruppo:';

  @override
  String get copyrightNotice =>
      'Progetto basato sul programma Emplake. Tutti i diritti riservati a Walter Alexandre Carnielli.';

  @override
  String get languageLabel => 'Lingua';

  @override
  String get playerName => 'Giocatore';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get close => 'Chiudi';

  @override
  String get appearance => 'Aspetto';

  @override
  String get systemTheme => 'Predefinito del dispositivo';

  @override
  String get lightTheme => 'Chiaro';

  @override
  String get darkTheme => 'Scuro';

  @override
  String get textSection => 'Testo';

  @override
  String get textFont => 'Carattere del testo';

  @override
  String get fontSystem => 'Predefinito di sistema';

  @override
  String get fontSansSerif => 'Sans serif';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMonospace => 'Monospace';

  @override
  String get textSize => 'Dimensione testo';

  @override
  String get textExample => 'Testo di esempio';

  @override
  String get appColor => 'Colore dell\'app';

  @override
  String get seedColorHint =>
      'Scegli un colore principale per generare la tavolozza del tema.';

  @override
  String get preview => 'Anteprima';

  @override
  String get changesImmediate =>
      'Le modifiche vengono applicate immediatamente.';

  @override
  String get justNow => 'Proprio ora';

  @override
  String historyLoadError(String error) {
    return 'Impossibile caricare la cronologia: $error';
  }

  @override
  String get profileHelpText =>
      'Qui puoi vedere tutte le equazioni che hai risolto nel tuo account.';

  @override
  String get leftSide => 'sinistro';

  @override
  String get rightSide => 'destro';

  @override
  String selectEquationSide(String side) {
    return 'Seleziona il lato $side dell\'equazione';
  }

  @override
  String addOperator(String operator) {
    return 'Aggiungi $operator';
  }

  @override
  String get powerOperator => 'potenza';

  @override
  String get moduloOperator => 'valore assoluto';

  @override
  String get floorOperator => 'parte intera inferiore';

  @override
  String get ceilingOperator => 'parte intera superiore';

  @override
  String helloPlayer(String name) {
    return 'Ciao, $name!';
  }

  @override
  String get tapToViewHistory =>
      'Tocca qui per visualizzare la cronologia delle soluzioni.';

  @override
  String get yourScores => 'I tuoi punteggi';

  @override
  String get points => 'punti';

  @override
  String get chooseDifficulty => 'Scegli una difficoltà';

  @override
  String startWithDifficulty(String difficulty) {
    return 'Inizia • $difficulty';
  }

  @override
  String get diffEasy => 'Facile';

  @override
  String get diffIntermediate => 'Intermedio';

  @override
  String get diffAdvanced => 'Avanzato';

  @override
  String get diffHard => 'Difficile';

  @override
  String get descEasy => 'Tutti gli operatori disponibili.';

  @override
  String get descIntermediate => 'Include potenze, radici e fattoriale.';

  @override
  String get descAdvanced => 'Un insieme ridotto di operatori.';

  @override
  String get descHard => 'Solo operazioni di base.';

  @override
  String get help => 'Aiuto';

  @override
  String get settings => 'Impostazioni';

  @override
  String get understood => 'Ho capito';

  @override
  String get difficultyHelpText =>
      'Scegli una difficoltà e tocca Inizia per avviare una nuova sfida. Tocca il tuo nome in alto per visualizzare il profilo e la cronologia delle soluzioni.';

  @override
  String get backToDifficulties => 'Torna alle difficoltà';

  @override
  String get profileAndHistory => 'Profilo e Cronologia';

  @override
  String get tapToAdd => 'Tocca per aggiungere';

  @override
  String get tapToSelect => 'Tocca per selezionare';

  @override
  String get verifyEquation => 'Verifica equazione';

  @override
  String get undoLast => 'Annulla ultimo elemento';

  @override
  String get skipPuzzle => 'Salta sfida';

  @override
  String get howToPlay => 'Come giocare';

  @override
  String get gameHelpText =>
      'I numeri e il segno di uguale sono già posizionati. Trascina gli operatori dalla tavolozza negli spazi tra i numeri per costruire un\'espressione su ciascun lato.\n\nAl termine, tocca Verifica. Gli operatori disponibili variano in base alla difficoltà. Per il valore assoluto, usa | prima e dopo l\'espressione; per floor e ceiling, usa ⌊…⌋ e ⌈…⌉.';

  @override
  String get latexRepresentation => 'Rappresentazione LaTeX';

  @override
  String get useAllFourNumbers =>
      'Usa tutti e quattro i numeri prima di verificare l\'equazione.';

  @override
  String get fillBothSides => 'Compila entrambi i lati dell\'equazione.';

  @override
  String equationMismatch(String left, String right) {
    return 'L\'uguaglianza non è valida: $left ≠ $right.';
  }

  @override
  String get equationCorrect => 'Corretto! Hai trovato un\'uguaglianza valida.';

  @override
  String get outOfRange =>
      'L\'espressione produce un valore fuori dall\'intervallo consentito.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'L\'operatore “$operator” non è disponibile al livello $difficulty.';
  }

  @override
  String get useProvidedNumbersOnly => 'Usa solo i numeri forniti dalla sfida.';

  @override
  String get useEachNumberOnce =>
      'Devi usare ciascuno dei quattro numeri esattamente una volta.';

  @override
  String get noExtraNumbers =>
      'Usa ogni numero fornito esattamente una volta, senza aggiungere altri numeri.';

  @override
  String unrecognizedChar(String char) {
    return 'Carattere non riconosciuto: “$char”.';
  }

  @override
  String get enterMathExpression => 'Inserisci un\'espressione matematica.';

  @override
  String get negativeSqrt =>
      'Impossibile calcolare la radice quadrata reale di un numero negativo.';

  @override
  String get invalidFactorial =>
      'Il fattoriale può essere applicato solo a numeri interi non negativi.';

  @override
  String get factorialTooLarge =>
      'Il risultato del fattoriale è troppo grande per questo gioco.';

  @override
  String get divisionByZero => 'La divisione per zero non è consentita.';

  @override
  String integerDivisionOnly(String difficulty) {
    return 'Al livello $difficulty, ogni divisione deve produrre un numero intero.';
  }

  @override
  String get notFiniteResult =>
      'L\'operazione non produce un numero reale finito.';

  @override
  String unexpectedToken(String token) {
    return 'Simbolo imprevisto: “$token”.';
  }

  @override
  String get incompleteExpression =>
      'L\'espressione è terminata prima di essere completata.';

  @override
  String expectedNumberOrParen(String token) {
    return 'Era previsto un numero o “(”, ma è stato trovato “$token”.';
  }

  @override
  String expectedToken(String expected) {
    return 'Era previsto “$expected”.';
  }

  @override
  String get signOut => 'Esci';

  @override
  String get solvedSolutions => 'Soluzioni Risolte';

  @override
  String get noSolutionsYet => 'Non hai ancora risolto alcuna sfida.';

  @override
  String get completePuzzlePrompt =>
      'Completa un\'equazione nel gioco per registrarla qui!';

  @override
  String numbersLabel(String numbers) {
    return 'Numeri: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return 'Risolto il $date';
  }

  @override
  String get saveSolutionError =>
      'Impossibile salvare il punteggio nel cloud. Controlla la connessione.';

  @override
  String get selectLanguage => 'Seleziona lingua';

  @override
  String get whatsNewTitle => 'Novità nella v0.3';

  @override
  String get whatsNewEquationDiffTitle => 'Difficoltà delle equazioni';

  @override
  String get whatsNewEquationDiffDesc =>
      'Scegli la difficoltà dei rompicapi (le modalità Avanzato e Difficile non hanno questa opzione).';

  @override
  String get whatsNewDragDropTitle => 'Trascina o tocca gli operatori';

  @override
  String get whatsNewDragDropDesc =>
      'Ora puoi trascinare gli operatori direttamente nell\'equazione oltre a toccarli.';

  @override
  String get whatsNewScrollViewTitle => 'Vista scorrevole dell\'equazione';

  @override
  String get whatsNewScrollViewDesc =>
      'Visualizzazione aggiornata dell\'equazione che scorre orizzontalmente se diventa troppo larga.';

  @override
  String get whatsNewDailyTitle => 'Sfida giornaliera';

  @override
  String get whatsNewDailyDesc =>
      'Aggiunta una sfida giornaliera con restrizioni specifiche sugli operatori.';

  @override
  String get gotIt => 'Ho capito!';

  @override
  String get hintApplied =>
      'Suggerimento applicato! Questo rompicapo varrà ora metà dei punti.';

  @override
  String get dailyChallengeCompleted => 'Sfida giornaliera completata!';

  @override
  String get puzzleLoadError => 'Impossibile caricare la sfida.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'Difficoltà equazione $rank';
  }

  @override
  String get hintTooltip => 'Suggerimento (dimezza i punti)';

  @override
  String get hintLabel => 'Suggerimento';

  @override
  String get tapToRemove => 'Tocca per rimuovere';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'Difficoltà rompicapo ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'Scegli se i rompicapi si adattano al tuo punteggio o fissano un livello specifico.';

  @override
  String get dynamicSelection => 'Selezione predefinita (dinamica)';

  @override
  String get dynamicSelectionDescription =>
      'Regola automaticamente la difficoltà dei rompicapi in base ai tuoi punti.';

  @override
  String get manualSelection => 'Selezione manuale';

  @override
  String get manualSelectionDescription =>
      'Scegli esattamente quale livello di soluzione vuoi esercitare.';

  @override
  String get continueToGame => 'Continua al gioco';

  @override
  String get rankingTop10 => 'Classifica Top 10';

  @override
  String get viewRanking => 'Vedi classifica';

  @override
  String get rankingTitle => 'Top 10 • Classifica';

  @override
  String rankingLoadError(String error) {
    return 'Impossibile caricare la classifica: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return 'Nessun giocatore ha ancora ottenuto punti in $difficulty.';
  }

  @override
  String get youLabel => 'Tu';

  @override
  String yourPosition(int rank, int score) {
    return 'La tua posizione: #$rank ($score pt)';
  }

  @override
  String get noScoreInDifficulty =>
      'Non hai ancora ottenuto punti in questa difficoltà.';

  @override
  String get dailyChallenge => 'Sfida giornaliera';

  @override
  String get completed => 'Completata';

  @override
  String get playDailyChallengeAgain => 'Gioca di nuovo la sfida giornaliera';

  @override
  String get playDailyChallenge => 'Gioca la sfida giornaliera';

  @override
  String get tierEasy => 'Facile (Livello 1–6)';

  @override
  String get tierIntermediate => 'Intermedio (Livello 7–11)';

  @override
  String get tierHard => 'Difficile (Livello 12–15)';

  @override
  String get tierVeryHard => 'Molto difficile (Livello 16–17)';

  @override
  String get tierExtreme => 'Estremo (Sfida libera)';

  @override
  String get playerFallback => 'Giocatore';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'Restrizione sfida: “$operator” non è consentito (usato $actual volte).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'Restrizione sfida: usa esattamente $expected “$operator” (ne hai usati $actual).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'Operatore unario sconosciuto: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'Operatore binario sconosciuto: $operator.';
  }
}
