// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'ബീറ്റ പതിപ്പ്';

  @override
  String get groupMembersTitle => 'ഗ്രൂപ്പ് അംഗങ്ങൾ:';

  @override
  String get copyrightNotice =>
      'Emplake പ്രോഗ്രാമിനെ അടിസ്ഥാനമാക്കിയുള്ള പ്രോജക്റ്റ്. എല്ലാ അവകാശങ്ങളും Walter Alexandre Carnielli-യിൽ നിക്ഷിപ്തമാണ്.';

  @override
  String get languageLabel => 'ഭാഷ';

  @override
  String get playerName => 'കളിക്കാരൻ';

  @override
  String get settingsTitle => 'ക്രമീകരണങ്ങൾ';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get appearance => 'രൂപഭാവം';

  @override
  String get systemTheme => 'ഉപകരണ ഡിഫോൾട്ട്';

  @override
  String get lightTheme => 'ലൈറ്റ്';

  @override
  String get darkTheme => 'ഡാർക്ക്';

  @override
  String get textSection => 'ടെക്സ്റ്റ്';

  @override
  String get textFont => 'ടെക്സ്റ്റ് ഫോണ്ട്';

  @override
  String get fontSystem => 'സിസ്റ്റം ഡിഫോൾട്ട്';

  @override
  String get fontSansSerif => 'സാൻസ് സെരിഫ്';

  @override
  String get fontSerif => 'സെരിഫ്';

  @override
  String get fontMonospace => 'മോണോസ്പേസ്';

  @override
  String get textSize => 'ടെക്സ്റ്റ് വലുപ്പം';

  @override
  String get textExample => 'മാതൃകാ ടെക്സ്റ്റ്';

  @override
  String get appColor => 'ആപ്പ് നിറം';

  @override
  String get seedColorHint =>
      'തീം പാലറ്റ് നിർമ്മിക്കാൻ ഒരു പ്രധാന നിറം തിരഞ്ഞെടുക്കുക.';

  @override
  String get preview => 'പ്രിവ്യൂ';

  @override
  String get changesImmediate => 'മാറ്റങ്ങൾ ഉടൻ ബാധകമാകും.';

  @override
  String get justNow => 'ഇപ്പോൾ തന്നെ';

  @override
  String historyLoadError(String error) {
    return 'ചരിത്രം ലോഡ് ചെയ്യാനായില്ല: $error';
  }

  @override
  String get profileHelpText =>
      'നിങ്ങളുടെ അക്കൗണ്ടിൽ പരിഹരിച്ച എല്ലാ സമവാക്യങ്ങളും ഇവിടെ കാണാം.';

  @override
  String get leftSide => 'ഇടത്';

  @override
  String get rightSide => 'വലത്';

  @override
  String selectEquationSide(String side) {
    return 'സമവാക്യത്തിന്റെ $side വശം തിരഞ്ഞെടുക്കുക';
  }

  @override
  String addOperator(String operator) {
    return '$operator ചേർക്കുക';
  }

  @override
  String get powerOperator => 'ഘാതം';

  @override
  String get moduloOperator => 'കേവലമൂല്യം';

  @override
  String get floorOperator => 'ഫ്ലോർ';

  @override
  String get ceilingOperator => 'സീലിംഗ്';

  @override
  String helloPlayer(String name) {
    return 'നമസ്കാരം, $name!';
  }

  @override
  String get tapToViewHistory =>
      'നിങ്ങളുടെ പരിഹാര ചരിത്രം കാണാൻ ഇവിടെ ടാപ്പ് ചെയ്യുക.';

  @override
  String get yourScores => 'നിങ്ങളുടെ സ്കോറുകൾ';

  @override
  String get points => 'പോയിന്റുകൾ';

  @override
  String get chooseDifficulty => 'ബുദ്ധിമുട്ട് തിരഞ്ഞെടുക്കുക';

  @override
  String startWithDifficulty(String difficulty) {
    return 'ആരംഭിക്കുക • $difficulty';
  }

  @override
  String get diffEasy => 'എളുപ്പം';

  @override
  String get diffIntermediate => 'ഇടത്തരം';

  @override
  String get diffAdvanced => 'വിപുലം';

  @override
  String get diffHard => 'കഠിനം';

  @override
  String get descEasy => 'എല്ലാ ഓപ്പറേറ്ററുകളും ലഭ്യമാണ്.';

  @override
  String get descIntermediate =>
      'ഘാതം, വർഗ്ഗമൂലം, ഫാക്ടോറിയൽ എന്നിവ ഉൾപ്പെടുന്നു.';

  @override
  String get descAdvanced => 'കുറഞ്ഞ ഓപ്പറേറ്ററുകളുടെ കൂട്ടം.';

  @override
  String get descHard => 'അടിസ്ഥാന ക്രിയകൾ മാത്രം.';

  @override
  String get help => 'സഹായം';

  @override
  String get settings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get understood => 'മനസ്സിലായി';

  @override
  String get difficultyHelpText =>
      'ഒരു ബുദ്ധിമുട്ട് തിരഞ്ഞെടുത്ത് പുതിയ വെല്ലുവിളി ആരംഭിക്കാൻ ആരംഭിക്കുക ടാപ്പ് ചെയ്യുക. നിങ്ങളുടെ പ്രൊഫൈലും പരിഹാര ചരിത്രവും കാണാൻ മുകളിലുള്ള പേരിൽ ടാപ്പ് ചെയ്യുക.';

  @override
  String get backToDifficulties => 'ബുദ്ധിമുട്ടുകളിലേക്ക് മടങ്ങുക';

  @override
  String get profileAndHistory => 'പ്രൊഫൈലും ചരിത്രവും';

  @override
  String get tapToAdd => 'ചേർക്കാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String get tapToSelect => 'തിരഞ്ഞെടുക്കാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String get verifyEquation => 'സമവാക്യം പരിശോധിക്കുക';

  @override
  String get undoLast => 'അവസാന ഇനം പഴയപടിയാക്കുക';

  @override
  String get skipPuzzle => 'വെല്ലുവിളി ഒഴിവാക്കുക';

  @override
  String get howToPlay => 'എങ്ങനെ കളിക്കാം';

  @override
  String get gameHelpText =>
      'സംഖ്യകളും സമചിഹ്നവും ഇതിനകം ക്രമീകരിച്ചിരിക്കുന്നു. ഓരോ വശത്തും ഒരു സമവാക്യം നിർമ്മിക്കാൻ പാലറ്റിൽ നിന്ന് ഓപ്പറേറ്ററുകൾ സംഖ്യകൾക്കിടയിലുള്ള വിടവുകളിലേക്ക് വലിച്ചിടുക.\n\nപൂർത്തിയാകുമ്പോൾ പരിശോധിക്കുക ടാപ്പ് ചെയ്യുക. ലഭ്യമായ ഓപ്പറേറ്ററുകൾ ബുദ്ധിമുട്ടിനനുസരിച്ച് മാറുന്നു. കേവലമൂല്യത്തിനായി പദപ്രയോഗത്തിന് മുമ്പും ശേഷവും | ഉപയോഗിക്കുക; ഫ്ലോറിനും സീലിംഗിനുമായി ⌊…⌋, ⌈…⌉ എന്നിവ ഉപയോഗിക്കുക.';

  @override
  String get latexRepresentation => 'LaTeX രൂപം';

  @override
  String get useAllFourNumbers =>
      'സമവാക്യം പരിശോധിക്കുന്നതിന് മുമ്പ് നാല് സംഖ്യകളും ഉപയോഗിക്കുക.';

  @override
  String get fillBothSides => 'സമവാക്യത്തിന്റെ ഇരുവശങ്ങളും പൂരിപ്പിക്കുക.';

  @override
  String equationMismatch(String left, String right) {
    return 'സമവാക്യം ശരിയല്ല: $left ≠ $right.';
  }

  @override
  String get equationCorrect =>
      'ശരിയാണ്! നിങ്ങൾ സാധുവായ ഒരു സമവാക്യം കണ്ടെത്തി.';

  @override
  String get outOfRange =>
      'പദപ്രയോഗം അനുവദനീയമായ പരിധിക്ക് പുറത്തുള്ള മൂല്യം നൽകുന്നു.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return '“$operator” എന്ന ഓപ്പറേറ്റർ $difficulty തലത്തിൽ ലഭ്യമല്ല.';
  }

  @override
  String get useProvidedNumbersOnly =>
      'വെല്ലുവിളിയിൽ നൽകിയിരിക്കുന്ന സംഖ്യകൾ മാത്രം ഉപയോഗിക്കുക.';

  @override
  String get useEachNumberOnce =>
      'നാല് സംഖ്യകളിൽ ഓരോന്നും കൃത്യം ഒരു തവണ വീതം ഉപയോഗിക്കണം.';

  @override
  String get noExtraNumbers =>
      'മറ്റ് സംഖ്യകൾ ചേർക്കാതെ നൽകിയിരിക്കുന്ന ഓരോ സംഖ്യയും കൃത്യം ഒരു തവണ ഉപയോഗിക്കുക.';

  @override
  String unrecognizedChar(String char) {
    return 'തിരിച്ചറിയാത്ത അക്ഷരം: “$char”.';
  }

  @override
  String get enterMathExpression => 'ഒരു ഗണിത പദപ്രയോഗം നൽകുക.';

  @override
  String get negativeSqrt => 'നെഗറ്റീവ് സംഖ്യയുടെ വർഗ്ഗമൂലം കണക്കാക്കാനാവില്ല.';

  @override
  String get invalidFactorial =>
      'ഫാക്ടോറിയൽ നെഗറ്റീവ് അല്ലാത്ത പൂർണ്ണസംഖ്യകൾക്ക് മാത്രമേ ബാധകമാകൂ.';

  @override
  String get factorialTooLarge => 'ഈ ഗെയിമിന് ഫാക്ടോറിയൽ ഫലം വളരെ വലുതാണ്.';

  @override
  String get divisionByZero => 'പൂജ്യം കൊണ്ടുള്ള ഹരണം അനുവദനീയമല്ല.';

  @override
  String integerDivisionOnly(String difficulty) {
    return '$difficulty തലത്തിൽ, എല്ലാ ഹരണങ്ങളുടെയും ഫലം ഒരു പൂർണ്ണസംഖ്യയായിരിക്കണം.';
  }

  @override
  String get notFiniteResult =>
      'ഈ ക്രിയ പരിമിതമായ ഒരു രേഖീയ സംഖ്യ നൽകുന്നില്ല.';

  @override
  String unexpectedToken(String token) {
    return 'അപ്രതീക്ഷിത ടോക്കൺ: “$token”.';
  }

  @override
  String get incompleteExpression =>
      'പൂർത്തിയാകുന്നതിന് മുമ്പ് പദപ്രയോഗം അവസാനിച്ചു.';

  @override
  String expectedNumberOrParen(String token) {
    return 'ഒരു സംഖ്യയോ “(” ഓ പ്രതീക്ഷിച്ചു, പക്ഷേ “$token” ആണ് ലഭിച്ചത്.';
  }

  @override
  String expectedToken(String expected) {
    return '“$expected” പ്രതീക്ഷിച്ചു.';
  }

  @override
  String get signOut => 'സൈൻ ഔട്ട്';

  @override
  String get solvedSolutions => 'പരിഹരിച്ചവ';

  @override
  String get noSolutionsYet =>
      'നിങ്ങൾ ഇതുവരെ വെല്ലുവിളികളൊന്നും പരിഹരിച്ചിട്ടില്ല.';

  @override
  String get completePuzzlePrompt =>
      'ഇവിടെ രേഖപ്പെടുത്താൻ ഗെയിമിൽ ഒരു സമവാക്യം പൂർത്തിയാക്കുക!';

  @override
  String numbersLabel(String numbers) {
    return 'സംഖ്യകൾ: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return '$date-ന് പരിഹരിച്ചു';
  }

  @override
  String get saveSolutionError =>
      'നിങ്ങളുടെ സ്കോർ ക്ലൗഡിൽ സംരക്ഷിക്കാനായില്ല. കണക്ഷൻ പരിശോധിക്കുക.';

  @override
  String get selectLanguage => 'ഭാഷ തിരഞ്ഞെടുക്കുക';

  @override
  String get whatsNewTitle => 'v0.3-ലെ പുതിയ സവിശേഷതകൾ';

  @override
  String get whatsNewEquationDiffTitle => 'സമവാക്യത്തിന്റെ ബുദ്ധിമുട്ട്';

  @override
  String get whatsNewEquationDiffDesc =>
      'പസിലിന്റെ ബുദ്ധിമുട്ട് തിരഞ്ഞെടുക്കുക (വിപുലം, കഠിനം മോഡുകളിൽ ഈ ഓപ്ഷൻ ഇല്ല).';

  @override
  String get whatsNewDragDropTitle =>
      'ഓപ്പറേറ്ററുകൾ വലിച്ചിടുക അല്ലെങ്കിൽ ടാപ്പ് ചെയ്യുക';

  @override
  String get whatsNewDragDropDesc =>
      'ടാപ്പ് ചെയ്യുന്നതിനു പുറമെ ഇപ്പോൾ ഓപ്പറേറ്ററുകൾ നേരിട്ട് സമവാക്യത്തിലേക്ക് വലിച്ചിടാനും കഴിയും.';

  @override
  String get whatsNewScrollViewTitle => 'സ്ക്രോൾ ചെയ്യാവുന്ന സമവാക്യ കാഴ്ച';

  @override
  String get whatsNewScrollViewDesc =>
      'വലുതാകുമ്പോൾ തിരശ്ചീനമായി സ്ക്രോൾ ചെയ്യാൻ കഴിയുന്ന രീതിയിൽ സമവാക്യ കാഴ്ച പുതുക്കി.';

  @override
  String get whatsNewDailyTitle => 'പ്രതിദിന വെല്ലുവിളി';

  @override
  String get whatsNewDailyDesc =>
      'പ്രത്യേക ഓപ്പറേറ്റർ നിയന്ത്രണങ്ങളുള്ള ഒരു പ്രതിദിന വെല്ലുവിളി ചേർത്തു.';

  @override
  String get gotIt => 'മനസ്സിലായി!';

  @override
  String get hintApplied =>
      'സൂചന ബാധകമാക്കി! ഈ പസിലിക്ക് ഇപ്പോൾ പകുതി പോയിന്റുകൾ മാത്രമേ ലഭിക്കൂ.';

  @override
  String get dailyChallengeCompleted => 'പ്രതിദിന വെല്ലുവിളി പൂർത്തിയായി!';

  @override
  String get puzzleLoadError => 'വെല്ലുവിളി ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'സമവാക്യ ബുദ്ധിമുട്ട് $rank';
  }

  @override
  String get hintTooltip => 'സൂചന (പോയിന്റുകൾ പകുതിയാക്കുന്നു)';

  @override
  String get hintLabel => 'സൂചന';

  @override
  String get tapToRemove => 'നീക്കം ചെയ്യാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'പസിൽ ബുദ്ധിമുട്ട് ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'പസിലുകൾ നിങ്ങളുടെ സ്കോറിനനുസരിച്ച് മാറണോ അതോ ഒരു പ്രത്യേക ലെവൽ നിശ്ചയിക്കണോ എന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get dynamicSelection => 'ഡിഫോൾട്ട് തിരഞ്ഞെടുപ്പ് (ചലനാത്മകം)';

  @override
  String get dynamicSelectionDescription =>
      'നിങ്ങളുടെ പോയിന്റുകൾക്കനുസരിച്ച് പസിലിന്റെ ബുദ്ധിമുട്ട് സ്വയമേവ ക്രമീകരിക്കുന്നു.';

  @override
  String get manualSelection => 'മാനുവൽ തിരഞ്ഞെടുപ്പ്';

  @override
  String get manualSelectionDescription =>
      'നിങ്ങൾ പരിശീലിക്കാൻ ആഗ്രഹിക്കുന്ന പരിഹാര ലെവൽ കൃത്യമായി തിരഞ്ഞെടുക്കുക.';

  @override
  String get continueToGame => 'ഗെയിമിലേക്ക് തുടരുക';

  @override
  String get rankingTop10 => 'മികച്ച 10 റാങ്കിംഗ്';

  @override
  String get viewRanking => 'റാങ്കിംഗ് കാണുക';

  @override
  String get rankingTitle => 'മികച്ച 10 • റാങ്കിംഗ്';

  @override
  String rankingLoadError(String error) {
    return 'റാങ്കിംഗ് ലോഡ് ചെയ്യാനായില്ല: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return '$difficulty-ൽ ഇതുവരെ ഒരു കളിക്കാരനും സ്കോർ ചെയ്തിട്ടില്ല.';
  }

  @override
  String get youLabel => 'നിങ്ങൾ';

  @override
  String yourPosition(int rank, int score) {
    return 'നിങ്ങളുടെ സ്ഥാനം: #$rank ($score പോയിന്റ്)';
  }

  @override
  String get noScoreInDifficulty =>
      'ഈ ബുദ്ധിമുട്ടിൽ നിങ്ങൾ ഇതുവരെ സ്കോർ ചെയ്തിട്ടില്ല.';

  @override
  String get dailyChallenge => 'പ്രതിദിന വെല്ലുവിളി';

  @override
  String get completed => 'പൂർത്തിയായി';

  @override
  String get playDailyChallengeAgain => 'പ്രതിദിന വെല്ലുവിളി വീണ്ടും കളിക്കുക';

  @override
  String get playDailyChallenge => 'പ്രതിദിന വെല്ലുവിളി കളിക്കുക';

  @override
  String get tierEasy => 'എളുപ്പം (ലെവൽ 1–6)';

  @override
  String get tierIntermediate => 'ഇടത്തരം (ലെവൽ 7–11)';

  @override
  String get tierHard => 'കഠിനം (ലെവൽ 12–15)';

  @override
  String get tierVeryHard => 'വളരെ കഠിനം (ലെവൽ 16–17)';

  @override
  String get tierExtreme => 'അതീവ കഠിനം (സ്വതന്ത്ര വെല്ലുവിളി)';

  @override
  String get playerFallback => 'കളിക്കാരൻ';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'വെല്ലുവിളി നിയന്ത്രണം: “$operator” അനുവദനീയമല്ല ($actual തവണ ഉപയോഗിച്ചു).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'വെല്ലുവിളി നിയന്ത്രണം: കൃത്യം $expected “$operator” ഉപയോഗിക്കുക (നിങ്ങൾ $actual ഉപയോഗിച്ചു).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'അജ്ഞാത ഏകാംഗ ഓപ്പറേറ്റർ: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'അജ്ഞാത ദ്വയാംഗ ഓപ്പറേറ്റർ: $operator.';
  }
}
