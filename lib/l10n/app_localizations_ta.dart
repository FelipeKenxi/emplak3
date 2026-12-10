// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'பீட்டா பதிப்பு';

  @override
  String get groupMembersTitle => 'குழு உறுப்பினர்கள்:';

  @override
  String get copyrightNotice =>
      'Emplake நிரலை அடிப்படையாகக் கொண்ட திட்டம். அனைத்து உரிமைகளும் Walter Alexandre Carnielli-க்கு உரியவை.';

  @override
  String get languageLabel => 'மொழி';

  @override
  String get playerName => 'வீரர்';

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get close => 'மூடு';

  @override
  String get appearance => 'தோற்றம்';

  @override
  String get systemTheme => 'சாதன இயல்புநிலை';

  @override
  String get lightTheme => 'ஒளி';

  @override
  String get darkTheme => 'இருள்';

  @override
  String get textSection => 'உரை';

  @override
  String get textFont => 'உரை எழுத்துரு';

  @override
  String get fontSystem => 'கணினி இயல்புநிலை';

  @override
  String get fontSansSerif => 'சான்ஸ் செரிஃப்';

  @override
  String get fontSerif => 'செரிஃப்';

  @override
  String get fontMonospace => 'மோனோஸ்பேஸ்';

  @override
  String get textSize => 'உரை அளவு';

  @override
  String get textExample => 'மாதிரி உரை';

  @override
  String get appColor => 'செயலி நிறம்';

  @override
  String get seedColorHint =>
      'தீம் வண்ணத் தட்டை உருவாக்க ஒரு முதன்மை நிறத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get preview => 'முன்னோட்டம்';

  @override
  String get changesImmediate => 'மாற்றங்கள் உடனடியாகப் பயன்படுத்தப்படும்.';

  @override
  String get justNow => 'இப்போதுதான்';

  @override
  String historyLoadError(String error) {
    return 'வரலாற்றை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get profileHelpText =>
      'உங்கள் கணக்கில் நீங்கள் தீர்த்த அனைத்துச் சமன்பாடுகளையும் இங்கே காணலாம்.';

  @override
  String get leftSide => 'இடது';

  @override
  String get rightSide => 'வலது';

  @override
  String selectEquationSide(String side) {
    return 'சமன்பாட்டின் $side பக்கத்தைத் தேர்ந்தெடுக்கவும்';
  }

  @override
  String addOperator(String operator) {
    return '$operator சேர்';
  }

  @override
  String get powerOperator => 'அடுக்கு';

  @override
  String get moduloOperator => 'மட்டு மதிப்பு';

  @override
  String get floorOperator => 'ஃப்ளோர்';

  @override
  String get ceilingOperator => 'சீலிங்';

  @override
  String helloPlayer(String name) {
    return 'வணக்கம், $name!';
  }

  @override
  String get tapToViewHistory => 'உங்கள் தீர்வு வரலாற்றைக் காண இங்கே தட்டவும்.';

  @override
  String get yourScores => 'உங்கள் மதிப்பெண்கள்';

  @override
  String get points => 'புள்ளிகள்';

  @override
  String get chooseDifficulty => 'கடினத்தன்மையைத் தேர்ந்தெடுக்கவும்';

  @override
  String startWithDifficulty(String difficulty) {
    return 'தொடங்கு • $difficulty';
  }

  @override
  String get diffEasy => 'எளிது';

  @override
  String get diffIntermediate => 'நடுத்தரம்';

  @override
  String get diffAdvanced => 'மேம்பட்டது';

  @override
  String get diffHard => 'கடினம்';

  @override
  String get descEasy => 'அனைத்துச் செயலிகளும் உள்ளன.';

  @override
  String get descIntermediate =>
      'அடுக்குகள், வர்க்கமூலங்கள் மற்றும் தொடர் பெருக்கல் அடங்கும்.';

  @override
  String get descAdvanced => 'குறைந்த எண்ணிக்கையிலான செயலிகள்.';

  @override
  String get descHard => 'அடிப்படைச் செயல்பாடுகள் மட்டுமே.';

  @override
  String get help => 'உதவி';

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get understood => 'புரிந்தது';

  @override
  String get difficultyHelpText =>
      'ஒரு கடினத்தன்மையைத் தேர்ந்தெடுத்து புதிய சவாலைத் தொடங்க தொடங்கு என்பதைத் தட்டவும். உங்கள் சுயவிவரம் மற்றும் தீர்வு வரலாற்றைக் காண மேலே உள்ள உங்கள் பெயரைத் தட்டவும்.';

  @override
  String get backToDifficulties => 'கடினத்தன்மைகளுக்குத் திரும்பு';

  @override
  String get profileAndHistory => 'சுயவிவரம் & வரலாறு';

  @override
  String get tapToAdd => 'சேர்க்கத் தட்டவும்';

  @override
  String get tapToSelect => 'தேர்ந்தெடுக்கத் தட்டவும்';

  @override
  String get verifyEquation => 'சமன்பாட்டைச் சரிபார்';

  @override
  String get undoLast => 'கடைசி உருப்படியைச் செயல்தவிர்';

  @override
  String get skipPuzzle => 'சவாலைத் தவிர்';

  @override
  String get howToPlay => 'விளையாடுவது எப்படி';

  @override
  String get gameHelpText =>
      'எண்களும் சமக்குறியும் ஏற்கனவே வைக்கப்பட்டுள்ளன. ஒவ்வொரு பக்கத்திலும் ஒரு கோவையை உருவாக்கத் தட்டிலிருந்து செயலிகளை எண்களுக்கு இடையிலான இடைவெளிகளில் இழுத்து விடவும்.\n\nமுடிந்ததும் சரிபார் என்பதைத் தட்டவும். கிடைக்கும் செயலிகள் கடினத்தன்மைக்கு ஏற்ப மாறுபடும். மட்டு மதிப்புக்கு கோவைக்கு முன்னும் பின்னும் | பயன்படுத்தவும்; ஃப்ளோர் மற்றும் சீலிங்கிற்கு ⌊…⌋ மற்றும் ⌈…⌉ பயன்படுத்தவும்.';

  @override
  String get latexRepresentation => 'LaTeX வடிவம்';

  @override
  String get useAllFourNumbers =>
      'சமன்பாட்டைச் சரிபார்க்கும் முன் நான்கு எண்களையும் பயன்படுத்தவும்.';

  @override
  String get fillBothSides => 'சமன்பாட்டின் இரு பக்கங்களையும் நிரப்பவும்.';

  @override
  String equationMismatch(String left, String right) {
    return 'சமநிலை பொருந்தவில்லை: $left ≠ $right.';
  }

  @override
  String get equationCorrect =>
      'சரி! நீங்கள் சரியான சமநிலையைக் கண்டறிந்துள்ளீர்கள்.';

  @override
  String get outOfRange =>
      'கோவை அனுமதிக்கப்பட்ட வரம்பிற்கு வெளியே உள்ள மதிப்பை உருவாக்குகிறது.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return '“$operator” செயலி $difficulty நிலையில் இல்லை.';
  }

  @override
  String get useProvidedNumbersOnly =>
      'சவாலில் வழங்கப்பட்ட எண்களை மட்டுமே பயன்படுத்தவும்.';

  @override
  String get useEachNumberOnce =>
      'நான்கு எண்களில் ஒவ்வொன்றையும் சரியாக ஒருமுறை பயன்படுத்த வேண்டும்.';

  @override
  String get noExtraNumbers =>
      'வேறு எண்களைச் சேர்க்காமல் வழங்கப்பட்ட ஒவ்வொரு எண்ணையும் சரியாக ஒருமுறை பயன்படுத்தவும்.';

  @override
  String unrecognizedChar(String char) {
    return 'அங்கீகரிக்கப்படாத எழுத்து: “$char”.';
  }

  @override
  String get enterMathExpression => 'ஒரு கணிதக் கோவையை உள்ளிடவும்.';

  @override
  String get negativeSqrt =>
      'எதிர்மறை எண்ணின் மெய் வர்க்கமூலத்தைக் கணக்கிட முடியாது.';

  @override
  String get invalidFactorial =>
      'தொடர் பெருக்கலை எதிர்மறையற்ற முழு எண்களுக்கு மட்டுமே பயன்படுத்த முடியும்.';

  @override
  String get factorialTooLarge =>
      'இந்த விளையாட்டிற்குத் தொடர் பெருக்கல் முடிவு மிகவும் பெரியது.';

  @override
  String get divisionByZero => 'பூஜ்ஜியத்தால் வகுப்பது அனுமதிக்கப்படாது.';

  @override
  String integerDivisionOnly(String difficulty) {
    return '$difficulty நிலையில், ஒவ்வொரு வகுத்தலும் ஒரு முழு எண்ணைத் தர வேண்டும்.';
  }

  @override
  String get notFiniteResult =>
      'இந்தச் செயல்பாடு ஒரு வரையறுக்கப்பட்ட மெய்யெண்ணை உருவாக்கவில்லை.';

  @override
  String unexpectedToken(String token) {
    return 'எதிர்பாராத குறியீடு: “$token”.';
  }

  @override
  String get incompleteExpression => 'முழுமையடையும் முன்பே கோவை முடிவடைந்தது.';

  @override
  String expectedNumberOrParen(String token) {
    return 'ஒரு எண் அல்லது “(” எதிர்பார்க்கப்பட்டது, ஆனால் “$token” காணப்பட்டது.';
  }

  @override
  String expectedToken(String expected) {
    return '“$expected” எதிர்பார்க்கப்பட்டது.';
  }

  @override
  String get signOut => 'வெளியேறு';

  @override
  String get solvedSolutions => 'தீர்க்கப்பட்டவை';

  @override
  String get noSolutionsYet =>
      'நீங்கள் இன்னும் எந்தச் சவாலையும் தீர்க்கவில்லை.';

  @override
  String get completePuzzlePrompt =>
      'இங்கே பதிவு செய்ய விளையாட்டில் ஒரு சமன்பாட்டை நிறைவு செய்யவும்!';

  @override
  String numbersLabel(String numbers) {
    return 'எண்கள்: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return '$date அன்று தீர்க்கப்பட்டது';
  }

  @override
  String get saveSolutionError =>
      'உங்கள் மதிப்பெண்ணை மேகக்கணியில் சேமிக்க முடியவில்லை. இணைப்பைச் சரிபார்க்கவும்.';

  @override
  String get selectLanguage => 'மொழியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get whatsNewTitle => 'v0.3-இல் புதியவை';

  @override
  String get whatsNewEquationDiffTitle => 'சமன்பாடு கடினத்தன்மை';

  @override
  String get whatsNewEquationDiffDesc =>
      'புதிர் கடினத்தன்மையைத் தேர்ந்தெடுக்கவும் (மேம்பட்டது மற்றும் கடினம் முறைகளில் இந்த விருப்பம் இல்லை).';

  @override
  String get whatsNewDragDropTitle => 'செயலிகளை இழுக்கவும் அல்லது தட்டவும்';

  @override
  String get whatsNewDragDropDesc =>
      'தட்டுவதுடன் கூடுதலாக இப்போது செயலிகளை நேரடியாகச் சமன்பாட்டிற்குள் இழுக்கலாம்.';

  @override
  String get whatsNewScrollViewTitle => 'நகர்த்தக்கூடிய சமன்பாடு காட்சி';

  @override
  String get whatsNewScrollViewDesc =>
      'சமன்பாடு மிகவும் அகலமாகும்போது கிடைமட்டமாக நகர்த்தக்கூடிய வகையில் காட்சி புதுப்பிக்கப்பட்டுள்ளது.';

  @override
  String get whatsNewDailyTitle => 'தினசரி சவால்';

  @override
  String get whatsNewDailyDesc =>
      'குறிப்பிட்ட செயலி கட்டுப்பாடுகளுடன் தினசரி சவால் சேர்க்கப்பட்டுள்ளது.';

  @override
  String get gotIt => 'புரிந்தது!';

  @override
  String get hintApplied =>
      'குறிப்பு பயன்படுத்தப்பட்டது! இந்தப் புதிருக்கு இப்போது பாதிப் புள்ளிகள் மட்டுமே கிடைக்கும்.';

  @override
  String get dailyChallengeCompleted => 'தினசரி சவால் முடிந்தது!';

  @override
  String get puzzleLoadError => 'சவாலை ஏற்ற முடியவில்லை.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'சமன்பாடு கடினத்தன்மை $rank';
  }

  @override
  String get hintTooltip => 'குறிப்பு (புள்ளிகளைப் பாதியாக்கும்)';

  @override
  String get hintLabel => 'குறிப்பு';

  @override
  String get tapToRemove => 'நீக்கத் தட்டவும்';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'புதிர் கடினத்தன்மை ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'உங்கள் மதிப்பெண்ணுக்கு ஏற்ப புதிர்கள் மாற வேண்டுமா அல்லது குறிப்பிட்ட நிலையை நிர்ணயிக்க வேண்டுமா என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get dynamicSelection => 'இயல்புநிலைத் தேர்வு (மாறும்)';

  @override
  String get dynamicSelectionDescription =>
      'உங்கள் புள்ளிகளுக்கு ஏற்ப புதிர் கடினத்தன்மையைத் தானாகச் சரிசெய்கிறது.';

  @override
  String get manualSelection => 'கைமுறைத் தேர்வு';

  @override
  String get manualSelectionDescription =>
      'நீங்கள் பயிற்சி செய்ய விரும்பும் தீர்வு நிலையைத் துல்லியமாகத் தேர்ந்தெடுக்கவும்.';

  @override
  String get continueToGame => 'விளையாட்டிற்குத் தொடரவும்';

  @override
  String get rankingTop10 => 'முதல் 10 தரவரிசை';

  @override
  String get viewRanking => 'தரவரிசையைப் பார்';

  @override
  String get rankingTitle => 'முதல் 10 • தரவரிசை';

  @override
  String rankingLoadError(String error) {
    return 'தரவரிசையை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return '$difficulty-இல் இன்னும் எந்த வீரரும் மதிப்பெண் பெறவில்லை.';
  }

  @override
  String get youLabel => 'நீங்கள்';

  @override
  String yourPosition(int rank, int score) {
    return 'உங்கள் நிலை: #$rank ($score புள்ளிகள்)';
  }

  @override
  String get noScoreInDifficulty =>
      'இந்தக் கடினத்தன்மையில் நீங்கள் இன்னும் மதிப்பெண் பெறவில்லை.';

  @override
  String get dailyChallenge => 'தினசரி சவால்';

  @override
  String get completed => 'முடிந்தது';

  @override
  String get playDailyChallengeAgain => 'தினசரி சவாலை மீண்டும் விளையாடு';

  @override
  String get playDailyChallenge => 'தினசரி சவாலை விளையாடு';

  @override
  String get tierEasy => 'எளிது (நிலை 1–6)';

  @override
  String get tierIntermediate => 'நடுத்தரம் (நிலை 7–11)';

  @override
  String get tierHard => 'கடினம் (நிலை 12–15)';

  @override
  String get tierVeryHard => 'மிகக் கடினம் (நிலை 16–17)';

  @override
  String get tierExtreme => 'தீவிரம் (கட்டற்ற சவால்)';

  @override
  String get playerFallback => 'வீரர்';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'சவால் கட்டுப்பாடு: “$operator” அனுமதிக்கப்படவில்லை ($actual முறை பயன்படுத்தப்பட்டது).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'சவால் கட்டுப்பாடு: சரியாக $expected “$operator” பயன்படுத்தவும் (நீங்கள் $actual பயன்படுத்தினீர்கள்).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'தெரியாத ஒற்றைச் செயலி: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'தெரியாத இரட்டைச் செயலி: $operator.';
  }
}
