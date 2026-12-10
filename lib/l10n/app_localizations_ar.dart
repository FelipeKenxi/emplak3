// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'إمبلاك3';

  @override
  String get betaVersion => 'نسخة تجريبية';

  @override
  String get groupMembersTitle => 'أعضاء المجموعة:';

  @override
  String get copyrightNotice =>
      'مشروع مستوحى من برنامج Emplake. جميع الحقوق محفوظة لـ Walter Alexandre Carnielli.';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get playerName => 'لاعب';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get close => 'إغلاق';

  @override
  String get appearance => 'المظهر';

  @override
  String get systemTheme => 'افتراضي الجهاز';

  @override
  String get lightTheme => 'فاتح';

  @override
  String get darkTheme => 'داكن';

  @override
  String get textSection => 'النص';

  @override
  String get textFont => 'خط النص';

  @override
  String get fontSystem => 'افتراضي النظام';

  @override
  String get fontSansSerif => 'بدون سريف';

  @override
  String get fontSerif => 'سريف';

  @override
  String get fontMonospace => 'احادي المسافة';

  @override
  String get textSize => 'حجم النص';

  @override
  String get textExample => 'نص عينة';

  @override
  String get appColor => 'لون التطبيق';

  @override
  String get seedColorHint => 'اختر لوناً أساسياً لتوليد لوحة ألوان السمة.';

  @override
  String get preview => 'معاينة';

  @override
  String get changesImmediate => 'يتم تطبيق التغييرات على الفور.';

  @override
  String get justNow => 'الآن';

  @override
  String historyLoadError(String error) {
    return 'تعذر تحميل السجل: $error';
  }

  @override
  String get profileHelpText =>
      'هنا يمكنك رؤية جميع المعادلات التي قمت بحلها في حسابك.';

  @override
  String get leftSide => 'اليسار';

  @override
  String get rightSide => 'اليمين';

  @override
  String selectEquationSide(String side) {
    return 'اختر الجانب $side من المعادلة';
  }

  @override
  String addOperator(String operator) {
    return 'إضافة $operator';
  }

  @override
  String get powerOperator => 'أس';

  @override
  String get moduloOperator => 'باقي القسمة';

  @override
  String get floorOperator => 'أرضية';

  @override
  String get ceilingOperator => 'سقف';

  @override
  String helloPlayer(String name) {
    return 'مرحباً، $name!';
  }

  @override
  String get tapToViewHistory => 'انقر هنا لعرض سجل الحلول الخاصة بك.';

  @override
  String get yourScores => 'نتائجك';

  @override
  String get points => 'نقاط';

  @override
  String get chooseDifficulty => 'اختر مستوى الصعوبة';

  @override
  String startWithDifficulty(String difficulty) {
    return 'ابدأ • $difficulty';
  }

  @override
  String get diffEasy => 'سهل';

  @override
  String get diffIntermediate => 'متوسط';

  @override
  String get diffAdvanced => 'متقدم';

  @override
  String get diffHard => 'صعب';

  @override
  String get descEasy => 'جميع العمليات الحسابية متاحة.';

  @override
  String get descIntermediate => 'يتضمن الأسس، والجذور، والمضروب.';

  @override
  String get descAdvanced => 'مجموعة أصغر من العمليات الحسابية.';

  @override
  String get descHard => 'العمليات الأساسية فقط.';

  @override
  String get help => 'مساعدة';

  @override
  String get settings => 'الإعدادات';

  @override
  String get understood => 'فهمت';

  @override
  String get difficultyHelpText =>
      'اختر مستوى الصعوبة وانقر على \"ابدأ\" لبدء تحدٍ جديد. انقر على اسمك في الأعلى لعرض ملفك الشخصي وسجل الحلول.';

  @override
  String get backToDifficulties => 'العودة إلى مستويات الصعوبة';

  @override
  String get profileAndHistory => 'الملف الشخصي والسجل';

  @override
  String get tapToAdd => 'انقر للإضافة';

  @override
  String get tapToSelect => 'انقر للاختيار';

  @override
  String get verifyEquation => 'التحقق من المعادلة';

  @override
  String get undoLast => 'التراجع عن العنصر الأخير';

  @override
  String get skipPuzzle => 'تخطي التحدي';

  @override
  String get howToPlay => 'كيفية اللعب';

  @override
  String get gameHelpText =>
      'الأرقام وعلامة التساوي موضوعة مسبقاً. اسحب العمليات الحسابية من لوحة الألوان إلى الفراغات بين الأرقام لتكوين تعبير على كل جانب.\n\nعند الانتهاء، انقر على \"التحقق\". تختلف العمليات المتاحة حسب الصعوبة. للقيمة المطلقة، استخدم | قبل التعبير وبعده؛ للأرضية والسقف، استخدم ⌊…⌋ و ⌈…⌉.';

  @override
  String get latexRepresentation => 'تمثيل LaTeX';

  @override
  String get useAllFourNumbers =>
      'استخدم الأرقام الأربعة جميعها قبل التحقق من المعادلة.';

  @override
  String get fillBothSides => 'املأ كلا جانبي المعادلة.';

  @override
  String equationMismatch(String left, String right) {
    return 'المساواة غير صحيحة: $left ≠ $right.';
  }

  @override
  String get equationCorrect => 'صحيح! لقد وجدت مساواة صحيحة.';

  @override
  String get outOfRange => 'ينتج عن التعبير قيمة خارج النطاق المسموح به.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'العامل \"$operator\" غير متاح في مستوى $difficulty.';
  }

  @override
  String get useProvidedNumbersOnly => 'استخدم فقط الأرقام المقدمة من التحدي.';

  @override
  String get useEachNumberOnce =>
      'يجب عليك استخدام كل رقم من الأرقام الأربعة مرة واحدة بالضبط.';

  @override
  String get noExtraNumbers =>
      'استخدم كل رقم مقدم مرة واحدة بالضبط، دون إضافة أرقام أخرى.';

  @override
  String unrecognizedChar(String char) {
    return 'حرف غير معروف: “$char”.';
  }

  @override
  String get enterMathExpression => 'أدخل تعبيراً رياضياً.';

  @override
  String get negativeSqrt => 'تعذر حساب الجذر التربيعي الحقيقي لعدد سالب.';

  @override
  String get invalidFactorial =>
      'لا يمكن تطبيق المضروب إلا على الأعداد الصحيحة غير السالبة.';

  @override
  String get factorialTooLarge =>
      'نتيجة العامل كبيرة جداً بالنسبة لهذه اللعبة.';

  @override
  String get divisionByZero => 'لا يُسمح بالقسمة على الصفر.';

  @override
  String integerDivisionOnly(String difficulty) {
    return 'في مستوى $difficulty، يجب أن تؤدي كل عملية قسمة إلى عدد صحيح.';
  }

  @override
  String get notFiniteResult => 'لا تنتج العملية عدداً حقيقياً محدوداً.';

  @override
  String unexpectedToken(String token) {
    return 'رمز غير متوقع: “$token”.';
  }

  @override
  String get incompleteExpression => 'انتهى التعبير قبل اكتماله.';

  @override
  String expectedNumberOrParen(String token) {
    return 'الرجاء إدخال رقم أو “(”، ولكن تم العثور على “$token”.';
  }

  @override
  String expectedToken(String expected) {
    return 'متوقع “$expected”.';
  }

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get solvedSolutions => 'الحلول المكتملة';

  @override
  String get noSolutionsYet => 'لم تقم بحل أي تحديات حتى الآن.';

  @override
  String get completePuzzlePrompt => 'أكمل معادلة في اللعبة لتسجيلها هنا!';

  @override
  String numbersLabel(String numbers) {
    return 'الأرقام: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return 'تم الحل في $date';
  }

  @override
  String get saveSolutionError =>
      'تعذر حفظ نقاطك في السحابة. تحقق من اتصالك بالإنترنت.';

  @override
  String get selectLanguage => 'اختر اللغة';

  @override
  String get whatsNewTitle => 'ما الجديد في الإصدار 0.3';

  @override
  String get whatsNewEquationDiffTitle => 'صعوبة المعادلات';

  @override
  String get whatsNewEquationDiffDesc =>
      'اختر صعوبة اللغز (وضعا المتقدم والصعب لا يتضمنان هذا الخيار).';

  @override
  String get whatsNewDragDropTitle => 'سحب أو النقر على العمليات';

  @override
  String get whatsNewDragDropDesc =>
      'يمكنك الآن سحب العمليات مباشرة إلى المعادلة بالإضافة إلى النقر عليها.';

  @override
  String get whatsNewScrollViewTitle => 'عرض المعادلة القابل للتمرير';

  @override
  String get whatsNewScrollViewDesc =>
      'شاشة عرض معادلات مُحدّثة يتم تمريرها أفقياً إذا أصبحت عريضة جداً.';

  @override
  String get whatsNewDailyTitle => 'التحدي اليومي';

  @override
  String get whatsNewDailyDesc =>
      'تمت إضافة تحدٍ يومي مع قيود محددة على العمليات.';

  @override
  String get gotIt => 'فهمت!';

  @override
  String get hintApplied =>
      'تم تطبيق التلميح! سيصبح هذا اللغز بنصف النقاط الآن.';

  @override
  String get dailyChallengeCompleted => 'اكتمل التحدي اليومي!';

  @override
  String get puzzleLoadError => 'تعذر تحميل التحدي.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'صعوبة المعادلة $rank';
  }

  @override
  String get hintTooltip => 'تلميح (يقلل النقاط إلى النصف)';

  @override
  String get hintLabel => 'تلميح';

  @override
  String get tapToRemove => 'انقر للإزالة';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'صعوبة اللغز ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'اختر ما إذا كانت الألغاز تتناسب مع نقاطك أو تحدد مستوى معيناً.';

  @override
  String get dynamicSelection => 'التحديد الافتراضي (ديناميكي)';

  @override
  String get dynamicSelectionDescription =>
      'يضبط صعوبة اللغز تلقائياً وفقاً لنقاطك.';

  @override
  String get manualSelection => 'التحديد اليدوي';

  @override
  String get manualSelectionDescription =>
      'اختر بدقة مستوى الحل الذي تريد التدرب عليه.';

  @override
  String get continueToGame => 'المتابعة إلى اللعبة';

  @override
  String get rankingTop10 => 'قائمة أفضل 10';

  @override
  String get viewRanking => 'عرض الترتيب';

  @override
  String get rankingTitle => 'أفضل 10 • الترتيب';

  @override
  String rankingLoadError(String error) {
    return 'تعذر تحميل الترتيب: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return 'لم يحرز أي لاعب نقاطاً في $difficulty بعد.';
  }

  @override
  String get youLabel => 'أنت';

  @override
  String yourPosition(int rank, int score) {
    return 'مركزك: #$rank ($score نقطة)';
  }

  @override
  String get noScoreInDifficulty =>
      'لم تحرز نقاطاً في هذا المستوى من الصعوبة بعد.';

  @override
  String get dailyChallenge => 'التحدي اليومي';

  @override
  String get completed => 'مكتمل';

  @override
  String get playDailyChallengeAgain => 'لعب التحدي اليومي مرة أخرى';

  @override
  String get playDailyChallenge => 'لعب التحدي اليومي';

  @override
  String get tierEasy => 'سهل (المستوى 1–6)';

  @override
  String get tierIntermediate => 'متوسط (المستوى 7–11)';

  @override
  String get tierHard => 'صعب (المستوى 12–15)';

  @override
  String get tierVeryHard => 'صعب جداً (المستوى 16–17)';

  @override
  String get tierExtreme => 'القصوى (تحدٍ حر)';

  @override
  String get playerFallback => 'لاعب';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'قيد التحدي: \"$operator\" غير مسموح به (استُخدم $actual مرة).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'قيود التحدي: استخدم بالضبط $expected \"$operator\" (لقد استخدمت $actual).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'معامل أحادي غير معروف: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'معامل ثنائي غير معروف: $operator.';
  }
}
