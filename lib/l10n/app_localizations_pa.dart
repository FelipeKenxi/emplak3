// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'بیٹا ورژن';

  @override
  String get groupMembersTitle => 'گروپ ممبران:';

  @override
  String get copyrightNotice =>
      'Emplake پروگرام تے مبنی پروجیکٹ۔ جملہ حقوق بحق Walter Alexandre Carnielli محفوظ ہن۔';

  @override
  String get languageLabel => 'بولی';

  @override
  String get playerName => 'کھڈاری';

  @override
  String get settingsTitle => 'سیٹنگاں';

  @override
  String get close => 'بند کرو';

  @override
  String get appearance => 'دکھالا';

  @override
  String get systemTheme => 'ڈیوائس ڈیفالٹ';

  @override
  String get lightTheme => 'روشنی';

  @override
  String get darkTheme => 'ہنیرا';

  @override
  String get textSection => 'ٹیکسٹ';

  @override
  String get textFont => 'ٹیکسٹ فونٹ';

  @override
  String get fontSystem => 'سسٹم ڈیفالٹ';

  @override
  String get fontSansSerif => 'سینس سیرف';

  @override
  String get fontSerif => 'سیرف';

  @override
  String get fontMonospace => 'مونوسپیس';

  @override
  String get textSize => 'ٹیکسٹ سائز';

  @override
  String get textExample => 'نمونہ ٹیکسٹ';

  @override
  String get appColor => 'ایپ دا رنگ';

  @override
  String get seedColorHint => 'تھیم پیلیٹ بناؤن لئی اک بنیادی رنگ چُݨو۔';

  @override
  String get preview => 'پیش نظارہ';

  @override
  String get changesImmediate => 'تبدیلیاں فوری طور تے لاگو ہوندیاں ہن۔';

  @override
  String get justNow => 'ہُݨے';

  @override
  String historyLoadError(String error) {
    return 'تاریخ لوڈ نہیں ہو سکی: $error';
  }

  @override
  String get profileHelpText =>
      'ایتھے تُسیں اپنے اکاؤنٹ وچ حل کیتیاں ساریاں مساواتاں ویکھ سکدے او۔';

  @override
  String get leftSide => 'کھبے';

  @override
  String get rightSide => 'سجے';

  @override
  String selectEquationSide(String side) {
    return 'مساوات دا $side پاسہ چُݨو';
  }

  @override
  String addOperator(String operator) {
    return '$operator شامل کرو';
  }

  @override
  String get powerOperator => 'طاقت';

  @override
  String get moduloOperator => 'مطلق قدر';

  @override
  String get floorOperator => 'فلور';

  @override
  String get ceilingOperator => 'سیلنگ';

  @override
  String helloPlayer(String name) {
    return 'ست سری اکال / سلام، $name!';
  }

  @override
  String get tapToViewHistory => 'اپنے حل دی تاریخ ویکھن لئی ایتھے ٹیپ کرو۔';

  @override
  String get yourScores => 'تہاڈے سکور';

  @override
  String get points => 'پوائنٹس';

  @override
  String get chooseDifficulty => 'اوکھیائی چُݨو';

  @override
  String startWithDifficulty(String difficulty) {
    return 'شروع کرو • $difficulty';
  }

  @override
  String get diffEasy => 'آسان';

  @override
  String get diffIntermediate => 'درمیانہ';

  @override
  String get diffAdvanced => 'اگلا درجہ';

  @override
  String get diffHard => 'اوکھا';

  @override
  String get descEasy => 'سارے آپریٹر دستیاب ہن۔';

  @override
  String get descIntermediate => 'طاقت، جزر اتے فیکٹوریل شامل ہن۔';

  @override
  String get descAdvanced => 'آپریٹراں دا چھوٹا سیٹ۔';

  @override
  String get descHard => 'صرف بنیادی عمل۔';

  @override
  String get help => 'مدد';

  @override
  String get settings => 'سیٹنگاں';

  @override
  String get understood => 'سمجھ گیا';

  @override
  String get difficultyHelpText =>
      'اوکھیائی چُݨو اتے نواں چیلنج شروع کرن لئی شروع کرو تے ٹیپ کرو۔ اپنی پروفائل اتے حل دی تاریخ ویکھن لئی اتے اپنے ناں تے ٹیپ کرو۔';

  @override
  String get backToDifficulties => 'اوکھیائی تے واپس جاؤ';

  @override
  String get profileAndHistory => 'پروفائل اتے تاریخ';

  @override
  String get tapToAdd => 'شامل کرن لئی ٹیپ کرو';

  @override
  String get tapToSelect => 'چُݨن لئی ٹیپ کرو';

  @override
  String get verifyEquation => 'مساوات دی تصدیق کرو';

  @override
  String get undoLast => 'آخری آئٹم واپس کرو';

  @override
  String get skipPuzzle => 'چیلنج چھڈو';

  @override
  String get howToPlay => 'کیویں کھیڈیئے';

  @override
  String get gameHelpText =>
      'نمبر اتے برابری دا نشان پہلاں توں لگے ہوئے ہن۔ ہر پاسے عبارت بناؤن لئی پیلیٹ توں آپریٹراں نوں نمبراں دے وچکار کھچ کے رکھو۔\n\nمکمل ہوݨ تے تصدیق کرو تے ٹیپ کرو۔ دستیاب آپریٹر اوکھیائی دے حساب نال بدلدے ہن۔ مطلق قدر لئی عبارت توں پہلاں اتے بعد | ورتو؛ فلور اتے سیلنگ لئی ⌊…⌋ اتے ⌈…⌉ ورتو۔';

  @override
  String get latexRepresentation => 'LaTeX شکل';

  @override
  String get useAllFourNumbers =>
      'مساوات دی تصدیق کرن توں پہلاں چارے نمبر ورتو۔';

  @override
  String get fillBothSides => 'مساوات دے دوویں پاسے بھرو۔';

  @override
  String equationMismatch(String left, String right) {
    return 'برابری درست نہیں ہے: $left ≠ $right۔';
  }

  @override
  String get equationCorrect => 'درست! تُسیں اک صحیح برابری لبھ لئی ہے۔';

  @override
  String get outOfRange => 'عبارت اجازت شدہ حد توں باہر دا نتیجہ کڈھدی ہے۔';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'آپریٹر “$operator” $difficulty درجے تے دستیاب نہیں ہے۔';
  }

  @override
  String get useProvidedNumbersOnly => 'صرف چیلنج وچ دتے گئے نمبر ای ورتو۔';

  @override
  String get useEachNumberOnce =>
      'تہانوں چارے نمبراں وچوں ہر اک نوں صرف اک واری ورتنا پئے گا۔';

  @override
  String get noExtraNumbers =>
      'ہور نمبر شامل کیتے بغیر دتے گئے ہر نمبر نوں صرف اک واری ورتو۔';

  @override
  String unrecognizedChar(String char) {
    return 'ناپਛਾਣਿਆ ਅੱਖਰ: “$char”۔';
  }

  @override
  String get enterMathExpression => 'حسابی عبارت درج کرو۔';

  @override
  String get negativeSqrt => 'منفی نمبر دا حقیقی جزر نہیں کڈھیا جا سکدا۔';

  @override
  String get invalidFactorial =>
      'فیکٹوریل صرف غیر منفی مکمل نمبراں تے لاگو ہو سکدا ہے۔';

  @override
  String get factorialTooLarge => 'اس کھیڈ لئی فیکٹوریل دا نتیجہ بہت وڈا ہے۔';

  @override
  String get divisionByZero => 'صفر نال تقسیم دی اجازت نہیں ہے۔';

  @override
  String integerDivisionOnly(String difficulty) {
    return '$difficulty درجے تے، ہر تقسیم دا نتیجہ مکمل نمبر ہوݨا چاہیدا ہے۔';
  }

  @override
  String get notFiniteResult => 'ایہ عمل محدود حقیقی نمبر پیدا نہیں کردا۔';

  @override
  String unexpectedToken(String token) {
    return 'غیر متوقع ٹوکن: “$token”۔';
  }

  @override
  String get incompleteExpression => 'عبارت مکمل ہوݨ توں پہلاں ای مک گئی۔';

  @override
  String expectedNumberOrParen(String token) {
    return 'نمبر یا “(” دی امید سی، پر “$token” لبھیا۔';
  }

  @override
  String expectedToken(String expected) {
    return '“$expected” دی امید سی۔';
  }

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get solvedSolutions => 'حل کیتے گئے سوال';

  @override
  String get noSolutionsYet => 'تُسیں اجے تیکر کوئی چیلنج حل نہیں کیتا۔';

  @override
  String get completePuzzlePrompt =>
      'ایتھے ریکارڈ کرن لئی کھیڈ وچ اک مساوات مکمل کرو!';

  @override
  String numbersLabel(String numbers) {
    return 'نمبر: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return '$date نوں حل کیتا گیا';
  }

  @override
  String get saveSolutionError =>
      'تہاڈا سکور کلاؤڈ تے محفوظ نہیں ہو سکیا۔ اپنا کنکشن چیک کرو۔';

  @override
  String get selectLanguage => 'بولی چُݨو';

  @override
  String get whatsNewTitle => 'ورژن 0.3 دیاں نویاں گلاں';

  @override
  String get whatsNewEquationDiffTitle => 'مساوات دی اوکھیائی';

  @override
  String get whatsNewEquationDiffDesc =>
      'پہیلی دی اوکھیائی چُݨو (اگلا درجہ اتے اوکھا موڈ وچ ایہ اختیار نہیں ہے)۔';

  @override
  String get whatsNewDragDropTitle => 'آپریٹر کھچو یا ٹیپ کرو';

  @override
  String get whatsNewDragDropDesc =>
      'ہُݨ تُسیں ٹیپ کرن دے نال نال آپریٹراں نوں سدھا مساوات وچ کھچ کے وی پا سکدے او۔';

  @override
  String get whatsNewScrollViewTitle => 'سکرول ہوݨ والا مساوات نظارہ';

  @override
  String get whatsNewScrollViewDesc =>
      'مساوات دی دکھ نوں اپڈیٹ کیتا گیا ہے جے ایہ بہت وڈی ہو جاوے تاں سائیڈ تے سکرول ہو سکدی ہے۔';

  @override
  String get whatsNewDailyTitle => 'روزانہ چیلنج';

  @override
  String get whatsNewDailyDesc =>
      'خاص آپریٹر پابندیاں نال اک روزانہ چیلنج شامل کیتا گیا ہے۔';

  @override
  String get gotIt => 'سمجھ گیا!';

  @override
  String get hintApplied =>
      'اشارہ لاگو ہو گیا! اس پہیلی دے ہُݨ ادھے پوائنٹس ملن گے۔';

  @override
  String get dailyChallengeCompleted => 'روزانہ چیلنج مکمل ہو گیا!';

  @override
  String get puzzleLoadError => 'چیلنج لوڈ نہیں ہو سکیا۔';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'مساوات اوکھیائی $rank';
  }

  @override
  String get hintTooltip => 'اشارہ (پوائنٹس ادھے کر دیندا ہے)';

  @override
  String get hintLabel => 'اشارہ';

  @override
  String get tapToRemove => 'ہٹاؤن لئی ٹیپ کرو';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'پہیلی دی اوکھیائی ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'چُݨو کہ پہیلیاں تہاڈے سکور دے حساب نال بدلن یا کوئی خاص درجہ مقرر ہووے۔';

  @override
  String get dynamicSelection => 'ڈیفالٹ چوݨ (متحرک)';

  @override
  String get dynamicSelectionDescription =>
      'تہاڈے پوائنٹس دے حساب نال پہیلی دی اوکھیائی خود بخود طے کردا ہے۔';

  @override
  String get manualSelection => 'دستی چوݨ';

  @override
  String get manualSelectionDescription =>
      'بالکل اوہ حل درجہ چُݨو جس دی تُسیں مشق کرنا چاہندے او۔';

  @override
  String get continueToGame => 'کھیڈ جاری رکھو';

  @override
  String get rankingTop10 => 'ٹاپ 10 رینکنگ';

  @override
  String get viewRanking => 'رینکنگ ویکھو';

  @override
  String get rankingTitle => 'ٹاپ 10 • رینکنگ';

  @override
  String rankingLoadError(String error) {
    return 'رینکنگ لوڈ نہیں ہو سکی: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return '$difficulty وچ اجے تیکر کسے کھڈاری نے سکور نہیں کیتا۔';
  }

  @override
  String get youLabel => 'تُسیں';

  @override
  String yourPosition(int rank, int score) {
    return 'تہاڈا درجہ: #$rank ($score پوائنٹس)';
  }

  @override
  String get noScoreInDifficulty =>
      'تُسیں اس اوکھیائی وچ اجے تیکر سکور نہیں کیتا۔';

  @override
  String get dailyChallenge => 'روزانہ چیلنج';

  @override
  String get completed => 'مکمل';

  @override
  String get playDailyChallengeAgain => 'روزانہ چیلنج فیر کھیڈو';

  @override
  String get playDailyChallenge => 'روزانہ چیلنج کھیڈو';

  @override
  String get tierEasy => 'آسان (درجہ 1–6)';

  @override
  String get tierIntermediate => 'درمیانہ (درجہ 7–11)';

  @override
  String get tierHard => 'اوکھا (درجہ 12–15)';

  @override
  String get tierVeryHard => 'بہت اوکھا (درجہ 16–17)';

  @override
  String get tierExtreme => 'انتہائی اوکھا (آزاد چیلنج)';

  @override
  String get playerFallback => 'کھڈاری';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'چیلنج پابندی: “$operator” دی اجازت نہیں ہے ($actual واری ورتیا گیا)۔';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'چیلنج پابندی: بالکل $expected “$operator” ورتو (تُسیں $actual ورتے)۔';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'انجان یک رکنی آپریٹر: $operator۔';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'انجان دو رکنی آپریٹر: $operator۔';
  }
}
