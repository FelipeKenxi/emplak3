// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'بیٹا ورژن';

  @override
  String get groupMembersTitle => 'گروپ کے اراکین:';

  @override
  String get copyrightNotice =>
      'Emplake پروگرام پر مبنی پروجیکٹ۔ جملہ حقوق بحق Walter Alexandre Carnielli محفوظ ہیں۔';

  @override
  String get languageLabel => 'زبان';

  @override
  String get playerName => 'کھلاڑی';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get close => 'بند کریں';

  @override
  String get appearance => 'ظاہری شکل';

  @override
  String get systemTheme => 'ڈیوائس ڈیفالٹ';

  @override
  String get lightTheme => 'لائٹ';

  @override
  String get darkTheme => 'ڈارک';

  @override
  String get textSection => 'متن';

  @override
  String get textFont => 'متن کا فونٹ';

  @override
  String get fontSystem => 'سسٹم ڈیفالٹ';

  @override
  String get fontSansSerif => 'سینس سیرف';

  @override
  String get fontSerif => 'سیرف';

  @override
  String get fontMonospace => 'مونوسپیس';

  @override
  String get textSize => 'متن کا سائز';

  @override
  String get textExample => 'نمونہ متن';

  @override
  String get appColor => 'ایپ کا رنگ';

  @override
  String get seedColorHint =>
      'تھیم پیلیٹ بنانے کے لیے ایک بنیادی رنگ منتخب کریں۔';

  @override
  String get preview => 'پیش نظارہ';

  @override
  String get changesImmediate => 'تبدیلیاں فوری طور پر لاگو ہوتی ہیں۔';

  @override
  String get justNow => 'ابھی';

  @override
  String historyLoadError(String error) {
    return 'تاریخ لوڈ نہیں ہو سکی: $error';
  }

  @override
  String get profileHelpText =>
      'یہاں آپ اپنے اکاؤنٹ میں حل کی گئی تمام مساواتیں دیکھ سکتے ہیں۔';

  @override
  String get leftSide => 'بائیں';

  @override
  String get rightSide => 'دائیں';

  @override
  String selectEquationSide(String side) {
    return 'مساوات کی $side جانب منتخب کریں';
  }

  @override
  String addOperator(String operator) {
    return '$operator شامل کریں';
  }

  @override
  String get powerOperator => 'قوت';

  @override
  String get moduloOperator => 'مطلق قدر';

  @override
  String get floorOperator => 'فلور';

  @override
  String get ceilingOperator => 'سیلنگ';

  @override
  String helloPlayer(String name) {
    return 'ہیلو، $name!';
  }

  @override
  String get tapToViewHistory =>
      'اپنے حل کی تاریخ دیکھنے کے لیے یہاں ٹیپ کریں۔';

  @override
  String get yourScores => 'آپ کے اسکور';

  @override
  String get points => 'پوائنٹس';

  @override
  String get chooseDifficulty => 'مشکل کا درجہ منتخب کریں';

  @override
  String startWithDifficulty(String difficulty) {
    return 'شروع کریں • $difficulty';
  }

  @override
  String get diffEasy => 'آسان';

  @override
  String get diffIntermediate => 'درمیانہ';

  @override
  String get diffAdvanced => 'اعلیٰ';

  @override
  String get diffHard => 'مشکل';

  @override
  String get descEasy => 'تمام آپریٹرز دستیاب ہیں۔';

  @override
  String get descIntermediate => 'قوت، جذر اور فیکٹوریل شامل ہیں۔';

  @override
  String get descAdvanced => 'آپریٹرز کا ایک چھوٹا سیٹ۔';

  @override
  String get descHard => 'صرف بنیادی عوامل۔';

  @override
  String get help => 'مدد';

  @override
  String get settings => 'ترتیبات';

  @override
  String get understood => 'سمجھ گیا';

  @override
  String get difficultyHelpText =>
      'مشکل کا درجہ منتخب کریں اور نیا چیلنج شروع کرنے کے لیے شروع کریں پر ٹیپ کریں۔ اپنی پروفائل اور حل کی تاریخ دیکھنے کے لیے اوپر اپنے نام پر ٹیپ کریں۔';

  @override
  String get backToDifficulties => 'مشکل کے درجات پر واپس جائیں';

  @override
  String get profileAndHistory => 'پروفائل اور تاریخ';

  @override
  String get tapToAdd => 'شامل کرنے کے لیے ٹیپ کریں';

  @override
  String get tapToSelect => 'منتخب کرنے کے لیے ٹیپ کریں';

  @override
  String get verifyEquation => 'مساوات کی تصدیق کریں';

  @override
  String get undoLast => 'آخری آئٹم واپس کریں';

  @override
  String get skipPuzzle => 'چیلنج چھوڑیں';

  @override
  String get howToPlay => 'کیسے کھیلیں';

  @override
  String get gameHelpText =>
      'اعداد اور برابری کا نشان پہلے سے موجود ہیں۔ ہر جانب عبارت بنانے کے لیے پیلیٹ سے آپریٹرز کو اعداد کے درمیان خالی جگہوں میں گھسیٹ کر رکھیں۔\n\nمکمل ہونے پر تصدیق کریں پر ٹیپ کریں۔ دستیاب آپریٹرز مشکل کے لحاظ سے مختلف ہوتے ہیں۔ مطلق قدر کے لیے عبارت سے پہلے اور بعد | استعمال کریں؛ فلور اور سیلنگ کے لیے ⌊…⌋ اور ⌈…⌉ استعمال کریں۔';

  @override
  String get latexRepresentation => 'LaTeX شکل';

  @override
  String get useAllFourNumbers =>
      'مساوات کی تصدیق کرنے سے پہلے چاروں اعداد استعمال کریں۔';

  @override
  String get fillBothSides => 'مساوات کے دونوں اطراف پُر کریں۔';

  @override
  String equationMismatch(String left, String right) {
    return 'برابری درست نہیں ہے: $left ≠ $right۔';
  }

  @override
  String get equationCorrect => 'درست! آپ نے ایک جائز برابری تلاش کر لی ہے۔';

  @override
  String get outOfRange => 'عبارت اجازت شدہ حد سے باہر کی قدر پیدا کرتی ہے۔';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'آپریٹر “$operator” $difficulty سطح پر دستیاب نہیں ہے۔';
  }

  @override
  String get useProvidedNumbersOnly =>
      'صرف چیلنج میں دیے گئے اعداد ہی استعمال کریں۔';

  @override
  String get useEachNumberOnce =>
      'آپ کو چاروں اعداد میں سے ہر ایک کو بالکل ایک بار استعمال کرنا ہوگا۔';

  @override
  String get noExtraNumbers =>
      'دیگر اعداد شامل کیے بغیر دیے گئے ہر عدد کو بالکل ایک بار استعمال کریں۔';

  @override
  String unrecognizedChar(String char) {
    return 'ناقابل شناخت حرف: “$char”۔';
  }

  @override
  String get enterMathExpression => 'حسابی عبارت درج کریں۔';

  @override
  String get negativeSqrt => 'منفی عدد کا حقیقی جذر المربع نہیں نکالا جا سکتا۔';

  @override
  String get invalidFactorial =>
      'فیکٹوریل صرف غیر منفی صحیح اعداد پر لاگو کیا جا سکتا ہے۔';

  @override
  String get factorialTooLarge =>
      'اس کھیل کے لیے فیکٹوریل کا نتیجہ بہت بڑا ہے۔';

  @override
  String get divisionByZero => 'صفر سے تقسیم کی اجازت نہیں ہے۔';

  @override
  String integerDivisionOnly(String difficulty) {
    return '$difficulty سطح پر، ہر تقسیم کا نتیجہ ایک صحیح عدد ہونا چاہیے۔';
  }

  @override
  String get notFiniteResult => 'یہ عمل محدود حقیقی عدد پیدا نہیں کرتا۔';

  @override
  String unexpectedToken(String token) {
    return 'غیر متوقع ٹوکن: “$token”۔';
  }

  @override
  String get incompleteExpression => 'عبارت مکمل ہونے سے پہلے ہی ختم ہو گئی۔';

  @override
  String expectedNumberOrParen(String token) {
    return 'عدد یا “(” متوقع تھا، لیکن “$token” ملا۔';
  }

  @override
  String expectedToken(String expected) {
    return '“$expected” متوقع تھا۔';
  }

  @override
  String get signOut => 'سائن آؤٹ کریں';

  @override
  String get solvedSolutions => 'حل شدہ سوالات';

  @override
  String get noSolutionsYet => 'آپ نے ابھی تک کوئی چیلنج حل نہیں کیا ہے۔';

  @override
  String get completePuzzlePrompt =>
      'یہاں ریکارڈ کرنے کے لیے کھیل میں ایک مساوات مکمل کریں!';

  @override
  String numbersLabel(String numbers) {
    return 'اعداد: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return '$date کو حل کیا گیا';
  }

  @override
  String get saveSolutionError =>
      'آپ کا اسکور کلاؤڈ پر محفوظ نہیں ہو سکا۔ اپنا کنکشن چیک کریں۔';

  @override
  String get selectLanguage => 'زبان منتخب کریں';

  @override
  String get whatsNewTitle => 'ورژن 0.3 میں نیا کیا ہے';

  @override
  String get whatsNewEquationDiffTitle => 'مساوات کی مشکل';

  @override
  String get whatsNewEquationDiffDesc =>
      'پہیلی کی مشکل منتخب کریں (اعلیٰ اور مشکل موڈز میں یہ اختیار نہیں ہے)۔';

  @override
  String get whatsNewDragDropTitle => 'آپریٹرز کو گھسیٹیں یا ٹیپ کریں';

  @override
  String get whatsNewDragDropDesc =>
      'اب آپ ٹیپ کرنے کے علاوہ آپریٹرز کو براہ راست مساوات میں گھسیٹ بھی سکتے ہیں۔';

  @override
  String get whatsNewScrollViewTitle => 'اسکرول ہونے والا مساوات منظر';

  @override
  String get whatsNewScrollViewDesc =>
      'مساوات کی نمائش کو اپ ڈیٹ کیا گیا ہے تاکہ بہت چوڑی ہونے پر افقی طور پر اسکرول ہو سکے۔';

  @override
  String get whatsNewDailyTitle => 'روزانہ چیلنج';

  @override
  String get whatsNewDailyDesc =>
      'مخصوص آپریٹر پابندیوں کے ساتھ ایک روزانہ چیلنج شامل کیا گیا ہے۔';

  @override
  String get gotIt => 'سمجھ گیا!';

  @override
  String get hintApplied =>
      'اشارہ لاگو کر دیا گیا! اس پہیلی کے اب آدھے پوائنٹس ملیں گے۔';

  @override
  String get dailyChallengeCompleted => 'روزانہ چیلنج مکمل ہو گیا!';

  @override
  String get puzzleLoadError => 'چیلنج لوڈ نہیں ہو سکا۔';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'مساوات کی مشکل $rank';
  }

  @override
  String get hintTooltip => 'اشارہ (پوائنٹس آدھے کر دیتا ہے)';

  @override
  String get hintLabel => 'اشارہ';

  @override
  String get tapToRemove => 'ہٹانے کے لیے ٹیپ کریں';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'پہیلی کی مشکل ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'منتخب کریں کہ آیا پہیلیاں آپ کے اسکور کے مطابق بدلیں یا ایک مخصوص سطح مقرر کریں۔';

  @override
  String get dynamicSelection => 'ڈیفالٹ انتخاب (متحرک)';

  @override
  String get dynamicSelectionDescription =>
      'آپ کے پوائنٹس کے مطابق پہیلی کی مشکل خود بخود ایڈجسٹ کرتا ہے۔';

  @override
  String get manualSelection => 'دستی انتخاب';

  @override
  String get manualSelectionDescription =>
      'بالکل وہی حل سطح منتخب کریں جس کی آپ مشق کرنا چاہتے ہیں۔';

  @override
  String get continueToGame => 'کھیل جاری رکھیں';

  @override
  String get rankingTop10 => 'ٹاپ 10 درجہ بندی';

  @override
  String get viewRanking => 'درجہ بندی دیکھیں';

  @override
  String get rankingTitle => 'ٹاپ 10 • درجہ بندی';

  @override
  String rankingLoadError(String error) {
    return 'درجہ بندی لوڈ نہیں ہو سکی: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return '$difficulty میں ابھی تک کسی کھلاڑی نے اسکور نہیں کیا ہے۔';
  }

  @override
  String get youLabel => 'آپ';

  @override
  String yourPosition(int rank, int score) {
    return 'آپ کی پوزیشن: #$rank ($score پوائنٹس)';
  }

  @override
  String get noScoreInDifficulty =>
      'آپ نے اس مشکل میں ابھی تک اسکور نہیں کیا ہے۔';

  @override
  String get dailyChallenge => 'روزانہ چیلنج';

  @override
  String get completed => 'مکمل';

  @override
  String get playDailyChallengeAgain => 'روزانہ چیلنج دوبارہ کھیلیں';

  @override
  String get playDailyChallenge => 'روزانہ چیلنج کھیلیں';

  @override
  String get tierEasy => 'آسان (سطح 1–6)';

  @override
  String get tierIntermediate => 'درمیانہ (سطح 7–11)';

  @override
  String get tierHard => 'مشکل (سطح 12–15)';

  @override
  String get tierVeryHard => 'بہت مشکل (سطح 16–17)';

  @override
  String get tierExtreme => 'انتہائی مشکل (آزاد چیلنج)';

  @override
  String get playerFallback => 'کھلاڑی';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'چیلنج پابندی: “$operator” کی اجازت نہیں ہے ($actual بار استعمال کیا گیا)۔';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'چیلنج پابندی: بالکل $expected “$operator” استعمال کریں (آپ نے $actual استعمال کیے)۔';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'نامعلوم یک رکنی آپریٹر: $operator۔';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'نامعلوم دو رکنی آپریٹر: $operator۔';
  }
}
