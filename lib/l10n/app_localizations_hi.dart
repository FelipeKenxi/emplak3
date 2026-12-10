// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'बीटा संस्करण';

  @override
  String get groupMembersTitle => 'समूह के सदस्य:';

  @override
  String get copyrightNotice =>
      'यह प्रोजेक्ट Emplake प्रोग्राम पर आधारित है। सर्वाधिकार Walter Alexandre Carnielli के पास सुरक्षित।';

  @override
  String get languageLabel => 'भाषा';

  @override
  String get playerName => 'खिलाड़ी';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get close => 'बंद करें';

  @override
  String get appearance => 'रूप-रंग';

  @override
  String get systemTheme => 'डिवाइस डिफ़ॉल्ट';

  @override
  String get lightTheme => 'लाइट';

  @override
  String get darkTheme => 'डार्क';

  @override
  String get textSection => 'टेक्स्ट';

  @override
  String get textFont => 'टेक्स्ट फ़ॉन्ट';

  @override
  String get fontSystem => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get fontSansSerif => 'सैन्स सेरिफ़';

  @override
  String get fontSerif => 'सेरिफ़';

  @override
  String get fontMonospace => 'मोनोस्पेस';

  @override
  String get textSize => 'टेक्स्ट का आकार';

  @override
  String get textExample => 'नमूना टेक्स्ट';

  @override
  String get appColor => 'ऐप का रंग';

  @override
  String get seedColorHint => 'थीम पैलेट बनाने के लिए एक मुख्य रंग चुनें।';

  @override
  String get preview => 'पूर्वावलोकन';

  @override
  String get changesImmediate => 'बदलाव तुरंत लागू होते हैं।';

  @override
  String get justNow => 'अभी-अभी';

  @override
  String historyLoadError(String error) {
    return 'इतिहास लोड नहीं हो सका: $error';
  }

  @override
  String get profileHelpText =>
      'यहाँ आप अपने खाते में हल किए गए सभी समीकरण देख सकते हैं।';

  @override
  String get leftSide => 'बायाँ';

  @override
  String get rightSide => 'दायाँ';

  @override
  String selectEquationSide(String side) {
    return 'समीकरण का $side पक्ष चुनें';
  }

  @override
  String addOperator(String operator) {
    return '$operator जोड़ें';
  }

  @override
  String get powerOperator => 'घात';

  @override
  String get moduloOperator => 'मापांक';

  @override
  String get floorOperator => 'फ़्लोर';

  @override
  String get ceilingOperator => 'सीलिंग';

  @override
  String helloPlayer(String name) {
    return 'नमस्ते, $name!';
  }

  @override
  String get tapToViewHistory =>
      'अपना समाधान इतिहास देखने के लिए यहाँ टैप करें।';

  @override
  String get yourScores => 'आपके अंक';

  @override
  String get points => 'अंक';

  @override
  String get chooseDifficulty => 'कठिनाई चुनें';

  @override
  String startWithDifficulty(String difficulty) {
    return 'शुरू करें • $difficulty';
  }

  @override
  String get diffEasy => 'आसान';

  @override
  String get diffIntermediate => 'मध्यम';

  @override
  String get diffAdvanced => 'उन्नत';

  @override
  String get diffHard => 'कठिन';

  @override
  String get descEasy => 'सभी ऑपरेटर उपलब्ध हैं।';

  @override
  String get descIntermediate => 'इसमें घात, वर्गमूल और फ़ैक्टोरियल शामिल हैं।';

  @override
  String get descAdvanced => 'ऑपरेटरों का एक छोटा सेट।';

  @override
  String get descHard => 'केवल बुनियादी संक्रियाएँ।';

  @override
  String get help => 'सहायता';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get understood => 'समझ गया';

  @override
  String get difficultyHelpText =>
      'एक कठिनाई चुनें और नई चुनौती शुरू करने के लिए शुरू करें पर टैप करें। अपनी प्रोफ़ाइल और समाधान इतिहास देखने के लिए शीर्ष पर अपने नाम पर टैप करें।';

  @override
  String get backToDifficulties => 'कठिनाइयों पर वापस जाएं';

  @override
  String get profileAndHistory => 'प्रोफ़ाइल और इतिहास';

  @override
  String get tapToAdd => 'जोड़ने के लिए टैप करें';

  @override
  String get tapToSelect => 'चुनने के लिए टैप करें';

  @override
  String get verifyEquation => 'समीकरण सत्यापित करें';

  @override
  String get undoLast => 'अंतिम आइटम पूर्ववत करें';

  @override
  String get skipPuzzle => 'चुनौती छोड़ें';

  @override
  String get howToPlay => 'कैसे खेलें';

  @override
  String get gameHelpText =>
      'संख्याएँ और बराबर का चिह्न पहले से रखे गए हैं। प्रत्येक पक्ष पर व्यंजक बनाने के लिए पैलेट से ऑपरेटरों को संख्याओं के बीच के रिक्त स्थानों में खींचें।\n\nपूरा होने पर, सत्यापित करें पर टैप करें। उपलब्ध ऑपरेटर कठिनाई के अनुसार बदलते हैं। निरपेक्ष मान के लिए व्यंजक से पहले और बाद में | का उपयोग करें; फ़्लोर और सीलिंग के लिए ⌊…⌋ और ⌈…⌉ का उपयोग करें।';

  @override
  String get latexRepresentation => 'LaTeX निरूपण';

  @override
  String get useAllFourNumbers =>
      'समीकरण सत्यापित करने से पहले सभी चार संख्याओं का उपयोग करें।';

  @override
  String get fillBothSides => 'समीकरण के दोनों पक्ष भरें।';

  @override
  String equationMismatch(String left, String right) {
    return 'समानता सही नहीं है: $left ≠ $right।';
  }

  @override
  String get equationCorrect => 'सही! आपने एक मान्य समानता खोज ली है।';

  @override
  String get outOfRange => 'व्यंजक अनुमत सीमा से बाहर का मान उत्पन्न करता है।';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'ऑपरेटर “$operator” $difficulty स्तर पर उपलब्ध नहीं है।';
  }

  @override
  String get useProvidedNumbersOnly =>
      'केवल चुनौती में दी गई संख्याओं का ही उपयोग करें।';

  @override
  String get useEachNumberOnce =>
      'आपको चारों संख्याओं में से प्रत्येक का ठीक एक बार उपयोग करना होगा।';

  @override
  String get noExtraNumbers =>
      'अन्य संख्याएँ जोड़े बिना दी गई प्रत्येक संख्या का ठीक एक बार उपयोग करें।';

  @override
  String unrecognizedChar(String char) {
    return 'अमान्य वर्ण: “$char”।';
  }

  @override
  String get enterMathExpression => 'एक गणितीय व्यंजक दर्ज करें।';

  @override
  String get negativeSqrt =>
      'ऋणात्मक संख्या का वास्तविक वर्गमूल नहीं निकाला जा सकता।';

  @override
  String get invalidFactorial =>
      'फ़ैक्टोरियल केवल गैर-ऋणात्मक पूर्णांकों पर लागू किया जा सकता है।';

  @override
  String get factorialTooLarge =>
      'इस खेल के लिए फ़ैक्टोरियल परिणाम बहुत बड़ा है।';

  @override
  String get divisionByZero => 'शून्य से भाग देना अनुमत नहीं है।';

  @override
  String integerDivisionOnly(String difficulty) {
    return '$difficulty स्तर पर, प्रत्येक भाग का परिणाम एक पूर्णांक होना चाहिए।';
  }

  @override
  String get notFiniteResult =>
      'यह संक्रिया एक परिमित वास्तविक संख्या उत्पन्न नहीं करती है।';

  @override
  String unexpectedToken(String token) {
    return 'अप्रत्याशित टोकन: “$token”।';
  }

  @override
  String get incompleteExpression =>
      'व्यंजक पूरा होने से पहले ही समाप्त हो गया।';

  @override
  String expectedNumberOrParen(String token) {
    return 'एक संख्या या “(” अपेक्षित था, लेकिन “$token” मिला।';
  }

  @override
  String expectedToken(String expected) {
    return '“$expected” अपेक्षित था।';
  }

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get solvedSolutions => 'हल किए गए समाधान';

  @override
  String get noSolutionsYet => 'आपने अभी तक कोई चुनौती हल नहीं की है।';

  @override
  String get completePuzzlePrompt =>
      'यहाँ रिकॉर्ड करने के लिए खेल में एक समीकरण पूरा करें!';

  @override
  String numbersLabel(String numbers) {
    return 'संख्याएँ: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return '$date को हल किया गया';
  }

  @override
  String get saveSolutionError =>
      'आपका स्कोर क्लाउड पर सहेजा नहीं जा सका। अपना कनेक्शन जांचें।';

  @override
  String get selectLanguage => 'भाषा चुनें';

  @override
  String get whatsNewTitle => 'संस्करण 0.3 में नया क्या है';

  @override
  String get whatsNewEquationDiffTitle => 'समीकरण की कठिनाई';

  @override
  String get whatsNewEquationDiffDesc =>
      'पहेली की कठिनाई चुनें (उन्नत और कठिन मोड में यह विकल्प नहीं है)।';

  @override
  String get whatsNewDragDropTitle => 'ऑपरेटर खींचें या टैप करें';

  @override
  String get whatsNewDragDropDesc =>
      'अब आप टैप करने के अलावा ऑपरेटरों को सीधे समीकरण में खींच सकते हैं।';

  @override
  String get whatsNewScrollViewTitle => 'स्क्रॉल करने योग्य समीकरण दृश्य';

  @override
  String get whatsNewScrollViewDesc =>
      'अपडेट किया गया समीकरण प्रदर्शन जो बहुत चौड़ा होने पर क्षैतिज रूप से स्क्रॉल होता है।';

  @override
  String get whatsNewDailyTitle => 'दैनिक चुनौती';

  @override
  String get whatsNewDailyDesc =>
      'विशिष्ट ऑपरेटर प्रतिबंधों के साथ एक दैनिक चुनौती जोड़ी गई है।';

  @override
  String get gotIt => 'समझ गया!';

  @override
  String get hintApplied =>
      'संकेत लागू किया गया! अब इस पहेली के आधे अंक मिलेंगे।';

  @override
  String get dailyChallengeCompleted => 'दैनिक चुनौती पूरी हुई!';

  @override
  String get puzzleLoadError => 'चुनौती लोड नहीं हो सकी।';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'समीकरण कठिनाई $rank';
  }

  @override
  String get hintTooltip => 'संकेत (अंक आधे कर देता है)';

  @override
  String get hintLabel => 'संकेत';

  @override
  String get tapToRemove => 'हटाने के लिए टैप करें';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'पहेली की कठिनाई ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'चुनें कि पहेलियाँ आपके स्कोर के अनुसार बदलें या एक निश्चित स्तर तय करें।';

  @override
  String get dynamicSelection => 'डिफ़ॉल्ट चयन (गतिशील)';

  @override
  String get dynamicSelectionDescription =>
      'आपके अंकों के अनुसार पहेली की कठिनाई स्वचालित रूप से समायोजित करता है।';

  @override
  String get manualSelection => 'मैन्युअल चयन';

  @override
  String get manualSelectionDescription =>
      'चुनें कि आप किस समाधान स्तर का अभ्यास करना चाहते हैं।';

  @override
  String get continueToGame => 'खेल जारी रखें';

  @override
  String get rankingTop10 => 'शीर्ष 10 रैंकिंग';

  @override
  String get viewRanking => 'रैंकिंग देखें';

  @override
  String get rankingTitle => 'शीर्ष 10 • रैंकिंग';

  @override
  String rankingLoadError(String error) {
    return 'रैंकिंग लोड नहीं हो सकी: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return '$difficulty में अभी तक किसी खिलाड़ी ने स्कोर नहीं किया है।';
  }

  @override
  String get youLabel => 'आप';

  @override
  String yourPosition(int rank, int score) {
    return 'आपका स्थान: #$rank ($score अंक)';
  }

  @override
  String get noScoreInDifficulty =>
      'आपने इस कठिनाई में अभी तक स्कोर नहीं किया है।';

  @override
  String get dailyChallenge => 'दैनिक चुनौती';

  @override
  String get completed => 'पूर्ण';

  @override
  String get playDailyChallengeAgain => 'दैनिक चुनौती फिर से खेलें';

  @override
  String get playDailyChallenge => 'दैनिक चुनौती खेलें';

  @override
  String get tierEasy => 'आसान (स्तर 1–6)';

  @override
  String get tierIntermediate => 'मध्यम (स्तर 7–11)';

  @override
  String get tierHard => 'कठिन (स्तर 12–15)';

  @override
  String get tierVeryHard => 'बहुत कठिन (स्तर 16–17)';

  @override
  String get tierExtreme => 'चरम (मुक्त चुनौती)';

  @override
  String get playerFallback => 'खिलाड़ी';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'चुनौती प्रतिबंध: “$operator” की अनुमति नहीं है ($actual बार उपयोग किया गया)।';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'चुनौती प्रतिबंध: ठीक $expected “$operator” का उपयोग करें (आपने $actual का उपयोग किया)।';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'अज्ञात एकल ऑपरेटर: $operator।';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'अज्ञात द्विआधारी ऑपरेटर: $operator।';
  }
}
