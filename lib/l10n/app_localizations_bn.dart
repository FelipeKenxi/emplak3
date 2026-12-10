// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'বিটা সংস্করণ';

  @override
  String get groupMembersTitle => 'দলের সদস্যবৃন্দ:';

  @override
  String get copyrightNotice =>
      'প্রকল্পটি এমপ্লেক প্রোগ্রামের উপর ভিত্তি করে তৈরি। সর্বস্বত্ব ওয়াল্টার আলেকজান্দ্ৰ কার্নিেলি কর্তৃক সংরক্ষিত।';

  @override
  String get languageLabel => 'ভাষা';

  @override
  String get playerName => 'খেলোয়াড়';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get appearance => 'চেহারা';

  @override
  String get systemTheme => 'ডিভাইসের ডিফল্ট';

  @override
  String get lightTheme => 'হালকা';

  @override
  String get darkTheme => 'গাঢ়';

  @override
  String get textSection => 'টেক্সট';

  @override
  String get textFont => 'টেক্সট ফন্ট';

  @override
  String get fontSystem => 'সিস্টেম ডিফল্ট';

  @override
  String get fontSansSerif => 'স্যান্স সেরিফ';

  @override
  String get fontSerif => 'সেরিফ';

  @override
  String get fontMonospace => 'মনোস্পেস';

  @override
  String get textSize => 'টেক্সটের আকার';

  @override
  String get textExample => 'নমুনা টেক্সট';

  @override
  String get appColor => 'অ্যাপের রঙ';

  @override
  String get seedColorHint => 'থিম প্যালেট তৈরি করতে একটি মূল রঙ বেছে নিন।';

  @override
  String get preview => 'প্রাকদর্শন';

  @override
  String get changesImmediate => 'পরিবর্তনগুলো সাথে সাথে প্রয়োগ করা হয়।';

  @override
  String get justNow => 'এইমাত্র';

  @override
  String historyLoadError(String error) {
    return 'ইতিহাস লোড করা যায়নি: $error';
  }

  @override
  String get profileHelpText =>
      'এখানে আপনি আপনার অ্যাকাউন্টে সমাধান করা সমস্ত সমীকরণ দেখতে পাবেন।';

  @override
  String get leftSide => 'বাম';

  @override
  String get rightSide => 'ডান';

  @override
  String selectEquationSide(String side) {
    return 'সমীকরণের $side দিকটি নির্বাচন করুন';
  }

  @override
  String addOperator(String operator) {
    return '$operator যোগ করুন';
  }

  @override
  String get powerOperator => 'ঘাত';

  @override
  String get moduloOperator => 'মডুলো';

  @override
  String get floorOperator => 'ফ্লোর';

  @override
  String get ceilingOperator => 'সিলিং';

  @override
  String helloPlayer(String name) {
    return 'হ্যালো, $name!';
  }

  @override
  String get tapToViewHistory =>
      'আপনার সমাধানের ইতিহাস দেখতে এখানে ট্যাপ করুন।';

  @override
  String get yourScores => 'আপনার স্কোর';

  @override
  String get points => 'পয়েন্ট';

  @override
  String get chooseDifficulty => 'একটি অসুবিধা নির্বাচন করুন';

  @override
  String startWithDifficulty(String difficulty) {
    return 'শুরু করুন • $difficulty';
  }

  @override
  String get diffEasy => 'সহজ';

  @override
  String get diffIntermediate => 'মধ্যবর্তী';

  @override
  String get diffAdvanced => 'উন্নত';

  @override
  String get diffHard => 'কঠিন';

  @override
  String get descEasy => 'সমস্ত অপারেটর উপলব্ধ।';

  @override
  String get descIntermediate => 'ঘাত, মূল এবং ফ্যাক্টরিয়াল অন্তর্ভুক্ত।';

  @override
  String get descAdvanced => 'অপারেটরের একটি ছোট সেট।';

  @override
  String get descHard => 'শুধুমাত্র মৌলিক অপারেশন।';

  @override
  String get help => 'সহায়তা';

  @override
  String get settings => 'সেটিংস';

  @override
  String get understood => 'বুঝেছি';

  @override
  String get difficultyHelpText =>
      'একটি অসুবিধা বেছে নিন এবং একটি নতুন চ্যালেঞ্জ শুরু করতে \'শুরু করুন\' এ ট্যাপ করুন। আপনার প্রোফাইল এবং সমাধানের ইতিহাস দেখতে শীর্ষে থাকা আপনার নামে ট্যাপ করুন।';

  @override
  String get backToDifficulties => 'অসুবিধাগুলোতে ফিরে যান';

  @override
  String get profileAndHistory => 'প্রোফাইল এবং ইতিহাস';

  @override
  String get tapToAdd => 'যোগ করতে ট্যাপ করুন';

  @override
  String get tapToSelect => 'নির্বাচন করতে ট্যাপ করুন';

  @override
  String get verifyEquation => 'সমীকরণ যাচাই করুন';

  @override
  String get undoLast => 'শেষ আইটেম পূর্বাবস্থায় ফেরান';

  @override
  String get skipPuzzle => 'চ্যালেঞ্জ এড়িয়ে চলুন';

  @override
  String get howToPlay => 'কিভাবে খেলতে হবে';

  @override
  String get gameHelpText =>
      'সংখ্যা এবং সমান চিহ্ন ইতিমধ্যে বসানো আছে। প্রতিটি পক্ষে একটি রাশি তৈরি করতে প্যালেট থেকে ফাঁকা স্থানগুলোতে অপারেটর টেনে আনুন।\n\nশেষ হলে, যাচাই করুন এ ট্যাপ করুন। উপলব্ধ অপারেটরগুলো অসুবিধার উপর নির্ভর করে পরিবর্তিত হয়। পরম মানের জন্য, রাশির আগে এবং পরে | ব্যবহার করুন; ফ্লোর এবং সিলিংয়ের জন্য, ⌊…⌋ এবং ⌈…⌉ ব্যবহার করুন।';

  @override
  String get latexRepresentation => 'ল্যাটেক (LaTeX) রূপ';

  @override
  String get useAllFourNumbers =>
      'সমীকরণ যাচাই করার আগে চারটি সংখ্যাই ব্যবহার করুন।';

  @override
  String get fillBothSides => 'সমীকরণের উভয় দিক পূরণ করুন।';

  @override
  String equationMismatch(String left, String right) {
    return 'সমতা প্রযোজ্য নয়: $left ≠ $right।';
  }

  @override
  String get equationCorrect => 'সঠিক! আপনি একটি বৈধ সমতা খুঁজে পেয়েছেন।';

  @override
  String get outOfRange => 'রাশিটি অনুমোদিত সীমার বাইরের একটি মান তৈরি করে।';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return '“$operator” অপারেটরটি $difficulty স্তরে উপলব্ধ নয়।';
  }

  @override
  String get useProvidedNumbersOnly =>
      'শুধুমাত্র চ্যালেঞ্জ দ্বারা প্রদত্ত সংখ্যাগুলো ব্যবহার করুন।';

  @override
  String get useEachNumberOnce =>
      'আপনাকে চারটি সংখ্যার প্রতিটিকে ঠিক একবার ব্যবহার করতে হবে।';

  @override
  String get noExtraNumbers =>
      'অন্য কোনো সংখ্যা যোগ না করে, প্রদত্ত প্রতিটি সংখ্যা ঠিক একবার ব্যবহার করুন।';

  @override
  String unrecognizedChar(String char) {
    return 'অচেনা অক্ষর: “$char”।';
  }

  @override
  String get enterMathExpression => 'একটি গাণিতিক রাশি লিখুন।';

  @override
  String get negativeSqrt => 'ঋণাত্মক সংখ্যার প্রকৃত বর্গমূল গণনা করা যায় না।';

  @override
  String get invalidFactorial =>
      'ফ্যাক্টরিয়াল শুধুমাত্র অ-ঋণাত্মক পূর্ণসংখ্যার ক্ষেত্রে প্রয়োগ করা যেতে পারে।';

  @override
  String get factorialTooLarge =>
      'এই গেমের জন্য ফ্যাকটোরিয়ালের ফলাফল খুব বড়।';

  @override
  String get divisionByZero => 'শূন্য দিয়ে ভাগ করা অনুমোদিত নয়।';

  @override
  String integerDivisionOnly(String difficulty) {
    return '$difficulty স্তরে, প্রতিটি ভাগের ফলাফল অবশ্যই একটি পূর্ণসংখ্যা হতে হবে।';
  }

  @override
  String get notFiniteResult =>
      'অপারেশনটি কোনো নির্দিষ্ট বাস্তব সংখ্যা তৈরি করে না।';

  @override
  String unexpectedToken(String token) {
    return 'অপ্রত্যাশিত টোকেন: “$token”।';
  }

  @override
  String get incompleteExpression =>
      'সম্পূর্ণ হওয়ার আগেই এক্সপ্রেশনটি শেষ হয়ে গেছে।';

  @override
  String expectedNumberOrParen(String token) {
    return 'একটি সংখ্যা বা “(” প্রত্যাশিত ছিল, কিন্তু “$token” পাওয়া গেছে।';
  }

  @override
  String expectedToken(String expected) {
    return '“$expected” প্রত্যাশিত ছিল।';
  }

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get solvedSolutions => 'সমাধানকৃত সমাধানসমূহ';

  @override
  String get noSolutionsYet => 'আপনি এখনও কোনো ধাঁধার সমাধান করেননি।';

  @override
  String get completePuzzlePrompt =>
      'এখানে রেকর্ড করতে গেমের একটি সমীকরণ সম্পূর্ণ করুন!';

  @override
  String numbersLabel(String numbers) {
    return 'সংখ্যাসমূহ: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return '$date-এ সমাধান করা হয়েছে';
  }

  @override
  String get saveSolutionError =>
      'ক্লাউডে আপনার স্কোর সংরক্ষণ করা যায়নি। আপনার সংযোগ পরীক্ষা করুন।';

  @override
  String get selectLanguage => 'ভাষা নির্বাচন করুন';

  @override
  String get whatsNewTitle => 'v0.3 সংস্করণে নতুন কী আছে';

  @override
  String get whatsNewEquationDiffTitle => 'সমীকরণের জটিলতা';

  @override
  String get whatsNewEquationDiffDesc =>
      'ধাঁধার জটিলতা বেছে নিন (অ্যাডভান্সড এবং হার্ড মোডে এই বিকল্পটি নেই)।';

  @override
  String get whatsNewDragDropTitle => 'অপারেটর ড্র্যাগ বা ট্যাপ করুন';

  @override
  String get whatsNewDragDropDesc =>
      'এখন আপনি ট্যাপ করার পাশাপাশি সরাসরি সমীকরণে অপারেটর ড্র্যাগ করতে পারেন।';

  @override
  String get whatsNewScrollViewTitle => 'স্ক্রোলযোগ্য সমীকরণ দৃশ্য';

  @override
  String get whatsNewScrollViewDesc =>
      'আপডেট করা সমীকরণ প্রদর্শন যা খুব চওড়া হলে অনুভূমিকভাবে স্ক্রোল করে।';

  @override
  String get whatsNewDailyTitle => 'দৈনিক চ্যালেঞ্জ';

  @override
  String get whatsNewDailyDesc =>
      'নির্দিষ্ট অপারেটরrestrictions সহ একটি দৈনিক চ্যালেঞ্জ যোগ করা হয়েছে।';

  @override
  String get gotIt => 'বুঝেছি!';

  @override
  String get hintApplied =>
      'ইঙ্গিত প্রয়োগ করা হয়েছে! এই ধাঁধাটি এখন অর্ধেক পয়েন্টের সমান হবে।';

  @override
  String get dailyChallengeCompleted => 'দৈনিক চ্যালেঞ্জ সম্পন্ন হয়েছে!';

  @override
  String get puzzleLoadError => 'চ্যালেঞ্জ লোড করা যায়নি।';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'সমীকরণের জটিলতা $rank';
  }

  @override
  String get hintTooltip => 'ইঙ্গিত (পয়েন্ট অর্ধেক করে দেয়)';

  @override
  String get hintLabel => 'ইঙ্গিত';

  @override
  String get tapToRemove => 'সরাতে ট্যাপ করুন';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'ধাঁধার জটিলতা ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'ধাঁধাগুলো আপনার স্কোরের সাথে সামঞ্জস্যপূর্ণ হবে নাকি একটি নির্দিষ্ট স্তর ঠিক করবে তা বেছে নিন।';

  @override
  String get dynamicSelection => 'ডিফল্ট নির্বাচন (ডাইনামিক)';

  @override
  String get dynamicSelectionDescription =>
      'আপনার পয়েন্ট অনুযায়ী স্বয়ংক্রিয়ভাবে ধাঁধার জটিলতা সামঞ্জস্য করে।';

  @override
  String get manualSelection => 'ম্যানুয়াল নির্বাচন';

  @override
  String get manualSelectionDescription =>
      'আপনি কোন সমাধান স্তরটি অনুশীলন করতে চান তা ঠিকভাবে বেছে নিন।';

  @override
  String get continueToGame => 'গেমে চালিয়ে যান';

  @override
  String get rankingTop10 => 'শীর্ষ ১০ র‍্যাঙ্কিং';

  @override
  String get viewRanking => 'র‍্যাঙ্কিং দেখুন';

  @override
  String get rankingTitle => 'শীর্ষ ১০ • র‍্যাঙ্কিং';

  @override
  String rankingLoadError(String error) {
    return 'র‍্যাঙ্কিং লোড করা যায়নি: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return '$difficulty-এ এখনও কোনো খেলোয়াড় স্কোর করেনি।';
  }

  @override
  String get youLabel => 'আপনি';

  @override
  String yourPosition(int rank, int score) {
    return 'আপনার অবস্থান: #$rank ($score পয়েন্ট)';
  }

  @override
  String get noScoreInDifficulty => 'এই জটিলতায় আপনি এখনও কোনো স্কোর করেননি।';

  @override
  String get dailyChallenge => 'দৈনিক চ্যালেঞ্জ';

  @override
  String get completed => 'সম্পন্ন হয়েছে';

  @override
  String get playDailyChallengeAgain => 'দৈনিক চ্যালেঞ্জ আবার খেলুন';

  @override
  String get playDailyChallenge => 'দৈনিক চ্যালেঞ্জ খেলুন';

  @override
  String get tierEasy => 'সহজ (স্তর ১–৬)';

  @override
  String get tierIntermediate => 'মধ্যবর্তী (স্তর ৭–১১)';

  @override
  String get tierHard => 'কঠিন (স্তর ১২–১৫)';

  @override
  String get tierVeryHard => 'খুব কঠিন (স্তর ১৬–১৭)';

  @override
  String get tierExtreme => 'অত্যন্ত কঠিন (ফ্রি চ্যালেঞ্জ)';

  @override
  String get playerFallback => 'খেলোয়াড়';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'চ্যালেঞ্জের নিষেধাজ্ঞা: \"$operator\" অনুমোদিত নয় ($actual বার ব্যবহার করা হয়েছে)।';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'চ্যালেঞ্জ সীমাবদ্ধতা: ঠিক $expectedটি \"$operator\" ব্যবহার করুন (আপনি ব্যবহার করেছেন $actualটি)।';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'অজানা ইউনারি অপারেটর: $operator।';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'অজানা বাইনারি অপারেটর: $operator।';
  }
}
