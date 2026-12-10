// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'Bersyong beta';

  @override
  String get groupMembersTitle => 'Mga miyembro ng grupo:';

  @override
  String get copyrightNotice =>
      'Proyektong nakabatay sa programang Emplake. Nakalaan ang lahat ng karapatan kay Walter Alexandre Carnielli.';

  @override
  String get languageLabel => 'Wika';

  @override
  String get playerName => 'Manlalaro';

  @override
  String get settingsTitle => 'Mga Setting';

  @override
  String get close => 'Isara';

  @override
  String get appearance => 'Hitsura';

  @override
  String get systemTheme => 'Default ng aparato';

  @override
  String get lightTheme => 'Maliwanag';

  @override
  String get darkTheme => 'Madilim';

  @override
  String get textSection => 'Teksto';

  @override
  String get textFont => 'Font ng teksto';

  @override
  String get fontSystem => 'Default ng sistema';

  @override
  String get fontSansSerif => 'Sans serif';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMonospace => 'Monospace';

  @override
  String get textSize => 'Laki ng teksto';

  @override
  String get textExample => 'Halimbawang teksto';

  @override
  String get appColor => 'Kulay ng app';

  @override
  String get seedColorHint =>
      'Pumili ng kulay na pagmumulan upang mabuo ang palette ng tema.';

  @override
  String get preview => 'Silipin';

  @override
  String get changesImmediate => 'Agad na inilalapat ang mga pagbabago.';

  @override
  String get justNow => 'Kamakailan lang';

  @override
  String historyLoadError(String error) {
    return 'Hindi ma-load ang kasaysayan: $error';
  }

  @override
  String get profileHelpText =>
      'Dito mo makikita ang lahat ng equation na nalutas mo sa iyong account.';

  @override
  String get leftSide => 'kaliwa';

  @override
  String get rightSide => 'kanan';

  @override
  String selectEquationSide(String side) {
    return 'Piliin ang $side na panig ng equation';
  }

  @override
  String addOperator(String operator) {
    return 'Magdagdag ng $operator';
  }

  @override
  String get powerOperator => 'power';

  @override
  String get moduloOperator => 'modulo';

  @override
  String get floorOperator => 'floor';

  @override
  String get ceilingOperator => 'ceiling';

  @override
  String helloPlayer(String name) {
    return 'Kamusta, $name!';
  }

  @override
  String get tapToViewHistory =>
      'I-tap dito para tingnan ang kasaysayan ng iyong mga solusyon.';

  @override
  String get yourScores => 'Ang iyong mga puntos';

  @override
  String get points => 'mga puntos';

  @override
  String get chooseDifficulty => 'Pumili ng antas ng hirap';

  @override
  String startWithDifficulty(String difficulty) {
    return 'Magsimula • $difficulty';
  }

  @override
  String get diffEasy => 'Madali';

  @override
  String get diffIntermediate => 'Katamtaman';

  @override
  String get diffAdvanced => 'Abante';

  @override
  String get diffHard => 'Mahirap';

  @override
  String get descEasy => 'Lahat ng operator ay available.';

  @override
  String get descIntermediate => 'May kasamang mga power, root, at factorial.';

  @override
  String get descAdvanced => 'Mas kaunting hanay ng mga operator.';

  @override
  String get descHard => 'Mga pangunahing operasyon lamang.';

  @override
  String get help => 'Tulong';

  @override
  String get settings => 'Mga Setting';

  @override
  String get understood => 'Nakuha ko';

  @override
  String get difficultyHelpText =>
      'Pumili ng hirap at i-tap ang Magsimula upang magsimula ng bagong hamon. I-tap ang iyong pangalan sa itaas upang tingnan ang iyong profile at kasaysayan ng solusyon.';

  @override
  String get backToDifficulties => 'Bumalik sa mga antas ng hirap';

  @override
  String get profileAndHistory => 'Profile at Kasaysayan';

  @override
  String get tapToAdd => 'I-tap para magdagdag';

  @override
  String get tapToSelect => 'I-tap para pumili';

  @override
  String get verifyEquation => 'I-verify ang equation';

  @override
  String get undoLast => 'I-undo ang huling item';

  @override
  String get skipPuzzle => 'Laktawan ang hamon';

  @override
  String get howToPlay => 'Paano maglaro';

  @override
  String get gameHelpText =>
      'Nakalagay na ang mga numero at ang equals sign. I-drag ang mga operator mula sa palette patungo sa mga puwang sa pagitan ng mga numero upang bumuo ng expression sa bawat panig.\n\nKapag tapos na, i-tap ang I-verify. Nag-iiba ang mga available na operator depende sa hirap. Para sa absolute value, gumamit ng | bago at pagkatapos ng expression; para sa floor at ceiling, gumamit ng ⌊…⌋ at ⌈…⌉.';

  @override
  String get latexRepresentation => 'Representasyong LaTeX';

  @override
  String get useAllFourNumbers =>
      'Gamitin ang lahat ng apat na numero bago i-verify ang equation.';

  @override
  String get fillBothSides => 'Punan ang parehong panig ng equation.';

  @override
  String equationMismatch(String left, String right) {
    return 'Hindi balido ang pagkakapantay: $left ≠ $right.';
  }

  @override
  String get equationCorrect => 'Tama! Nakahanap ka ng wastong pagkakapantay.';

  @override
  String get outOfRange =>
      'Ang expression ay lumilikha ng halagang nasa labas ng pinapayagang saklaw.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'Ang operator na “$operator” ay hindi available sa antas na $difficulty.';
  }

  @override
  String get useProvidedNumbersOnly =>
      'Gamitin lamang ang mga numerong ibinigay ng hamon.';

  @override
  String get useEachNumberOnce =>
      'Kailangan mong gamitin ang bawat isa sa apat na numero nang eksakto isang beses.';

  @override
  String get noExtraNumbers =>
      'Gamitin ang bawat ibinigay na numero nang eksakto isang beses, nang walang pagdaragdag ng iba pang mga numero.';

  @override
  String unrecognizedChar(String char) {
    return 'Hindi kilalang karakter: “$char”.';
  }

  @override
  String get enterMathExpression => 'Maglagay ng mathematical expression.';

  @override
  String get negativeSqrt =>
      'Hindi ma-compute ang tunay na square root ng isang negatibong numero.';

  @override
  String get invalidFactorial =>
      'Ang factorial ay maaari lamang ilapat sa mga di-negatibong integer.';

  @override
  String get factorialTooLarge =>
      'Ang resulta ng factorial ay masyadong malaki para sa larong ito.';

  @override
  String get divisionByZero => 'Hindi pinapayagan ang paghati sa zero.';

  @override
  String integerDivisionOnly(String difficulty) {
    return 'Sa antas na $difficulty, ang bawat paghati ay dapat magbunga ng isang buong numero.';
  }

  @override
  String get notFiniteResult =>
      'Ang operasyon ay hindi lumilikha ng isang may hangganang tunay na numero.';

  @override
  String unexpectedToken(String token) {
    return 'Hindi inaasahang token: “$token”.';
  }

  @override
  String get incompleteExpression => 'Nagtapos ang ekspresyon bago makumpleto.';

  @override
  String expectedNumberOrParen(String token) {
    return 'Inaasahan ang isang numero o “(”, ngunit nakita ang “$token”.';
  }

  @override
  String expectedToken(String expected) {
    return 'Inaasahan ang “$expected”.';
  }

  @override
  String get signOut => 'Mag-sign out';

  @override
  String get solvedSolutions => 'Mga Nalutas na Solusyon';

  @override
  String get noSolutionsYet => 'Wala ka pang nalutas na mga hamon.';

  @override
  String get completePuzzlePrompt =>
      'Kumpletuhin ang isang equation sa laro para maitala ito dito!';

  @override
  String numbersLabel(String numbers) {
    return 'Mga Numero: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return 'Nalutas noong $date';
  }

  @override
  String get saveSolutionError =>
      'Hindi ma-save ang iyong marka sa cloud. Suriin ang iyong koneksyon.';

  @override
  String get selectLanguage => 'Piliin ang Wika';

  @override
  String get whatsNewTitle => 'Ano ang Bago sa v0.3';

  @override
  String get whatsNewEquationDiffTitle => 'Kahirapan ng Equation';

  @override
  String get whatsNewEquationDiffDesc =>
      'Piliin ang kahirapan ng palaisipan (walang opsyon ang mga mode na Advanced at Hard).';

  @override
  String get whatsNewDragDropTitle => 'I-drag o I-tap ang mga Operator';

  @override
  String get whatsNewDragDropDesc =>
      'Maaari mo nang i-drag ang mga operator nang direkta sa equation bukod sa pag-tap.';

  @override
  String get whatsNewScrollViewTitle => 'Nai-scroll na View ng Equation';

  @override
  String get whatsNewScrollViewDesc =>
      'Na-update na display ng equation na nag-scroll nang pahalang kung ito ay masyadong malapad.';

  @override
  String get whatsNewDailyTitle => 'Araw-araw na Hamon';

  @override
  String get whatsNewDailyDesc =>
      'Nagdagdag ng araw-araw na hamon na may mga partikular na paghihigpit sa operator.';

  @override
  String get gotIt => 'Nakuha ko!';

  @override
  String get hintApplied =>
      'Naipatupad ang pahiwatig! Ang palaisipang ito ay nagkakahalaga na ngayon ng kalahating puntos.';

  @override
  String get dailyChallengeCompleted => 'Nakumpleto ang araw-araw na hamon!';

  @override
  String get puzzleLoadError => 'Hindi ma-load ang hamon.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'Kahirapan ng equation $rank';
  }

  @override
  String get hintTooltip => 'Pahiwatig (hinahati sa kalahati ang mga puntos)';

  @override
  String get hintLabel => 'Pahiwatig';

  @override
  String get tapToRemove => 'I-tap para alisin';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'Kahirapan ng palaisipan ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'Piliin kung ang mga palaisipan ay aangkop sa iyong marka o mag-ayos ng partikular na antas.';

  @override
  String get dynamicSelection => 'Default na pagpili (dynamic)';

  @override
  String get dynamicSelectionDescription =>
      'Awtomatikong inaayos ang kahirapan ng palaisipan ayon sa iyong mga puntos.';

  @override
  String get manualSelection => 'Manwal na pagpili';

  @override
  String get manualSelectionDescription =>
      'Piliin nang eksakto kung aling antas ng solusyon ang gusto mong sanayin.';

  @override
  String get continueToGame => 'Magpatuloy sa laro';

  @override
  String get rankingTop10 => 'Top 10 na ranggo';

  @override
  String get viewRanking => 'Tingnan ang ranggo';

  @override
  String get rankingTitle => 'Top 10 • Ranggo';

  @override
  String rankingLoadError(String error) {
    return 'Hindi ma-load ang ranggo: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return 'Wala pang manlalaro na nakapuntos sa $difficulty.';
  }

  @override
  String get youLabel => 'Ikaw';

  @override
  String yourPosition(int rank, int score) {
    return 'Ang iyong posisyon: #$rank ($score pts)';
  }

  @override
  String get noScoreInDifficulty => 'Wala ka pang puntos sa kahirapang ito.';

  @override
  String get dailyChallenge => 'Araw-araw na hamon';

  @override
  String get completed => 'Nakumpleto';

  @override
  String get playDailyChallengeAgain => 'Laruin muli ang araw-araw na hamon';

  @override
  String get playDailyChallenge => 'Laruin ang araw-araw na hamon';

  @override
  String get tierEasy => 'Madali (Antas 1–6)';

  @override
  String get tierIntermediate => 'Katamtaman (Antas 7–11)';

  @override
  String get tierHard => 'Mahirap (Antas 12–15)';

  @override
  String get tierVeryHard => 'Napakahirap (Antas 16–17)';

  @override
  String get tierExtreme => 'Extrem (Libreng hamon)';

  @override
  String get playerFallback => 'Manlalaro';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'Paghihigpit sa hamon: Ang \"$operator\" ay hindi pinapayagan (ginamit ng $actual na beses).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'Paghihigpit sa hamon: gumamit ng eksaktong $expected na \"$operator\" (gumamit ka ng $actual).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'Hindi kilalang unary operator: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'Hindi kilalang binary operator: $operator.';
  }
}
