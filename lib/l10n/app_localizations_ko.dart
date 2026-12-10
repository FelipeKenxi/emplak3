// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => '베타 버전';

  @override
  String get groupMembersTitle => '그룹 구성원:';

  @override
  String get copyrightNotice =>
      'Emplake 프로그램을 기반으로 한 프로젝트입니다. 모든 권리는 Walter Alexandre Carnielli에게 있습니다.';

  @override
  String get languageLabel => '언어';

  @override
  String get playerName => '플레이어';

  @override
  String get settingsTitle => '설정';

  @override
  String get close => '닫기';

  @override
  String get appearance => '화면 스타일';

  @override
  String get systemTheme => '기기 기본값';

  @override
  String get lightTheme => '라이트';

  @override
  String get darkTheme => '다크';

  @override
  String get textSection => '텍스트';

  @override
  String get textFont => '글꼴';

  @override
  String get fontSystem => '시스템 기본값';

  @override
  String get fontSansSerif => '산세리프';

  @override
  String get fontSerif => '세리프';

  @override
  String get fontMonospace => '고정폭';

  @override
  String get textSize => '글자 크기';

  @override
  String get textExample => '예시 텍스트';

  @override
  String get appColor => '앱 색상';

  @override
  String get seedColorHint => '테마 팔레트를 생성할 기본 색상을 선택하세요.';

  @override
  String get preview => '미리보기';

  @override
  String get changesImmediate => '변경 사항이 즉시 적용됩니다.';

  @override
  String get justNow => '방금 전';

  @override
  String historyLoadError(String error) {
    return '기록을 불러올 수 없습니다: $error';
  }

  @override
  String get profileHelpText => '여기에서 계정에 해결한 모든 방정식을 확인할 수 있습니다.';

  @override
  String get leftSide => '왼쪽';

  @override
  String get rightSide => '오른쪽';

  @override
  String selectEquationSide(String side) {
    return '방정식의 $side 변 선택';
  }

  @override
  String addOperator(String operator) {
    return '$operator 추가';
  }

  @override
  String get powerOperator => '거듭제곱';

  @override
  String get moduloOperator => '절댓값';

  @override
  String get floorOperator => '바닥 함수';

  @override
  String get ceilingOperator => '천장 함수';

  @override
  String helloPlayer(String name) {
    return '안녕하세요, $name님!';
  }

  @override
  String get tapToViewHistory => '풀이 기록을 보려면 여기를 탭하세요.';

  @override
  String get yourScores => '내 점수';

  @override
  String get points => '점';

  @override
  String get chooseDifficulty => '난이도 선택';

  @override
  String startWithDifficulty(String difficulty) {
    return '시작 • $difficulty';
  }

  @override
  String get diffEasy => '쉬움';

  @override
  String get diffIntermediate => '보통';

  @override
  String get diffAdvanced => '어려움';

  @override
  String get diffHard => '매우 어려움';

  @override
  String get descEasy => '모든 연산자를 사용할 수 있습니다.';

  @override
  String get descIntermediate => '거듭제곱, 제곱근, 팩토리얼이 포함됩니다.';

  @override
  String get descAdvanced => '더 적은 수의 연산자를 사용합니다.';

  @override
  String get descHard => '기본 연산만 사용할 수 있습니다.';

  @override
  String get help => '도움말';

  @override
  String get settings => '설정';

  @override
  String get understood => '확인';

  @override
  String get difficultyHelpText =>
      '난이도를 선택하고 시작을 탭하여 새 도전을 시작하세요. 상단의 이름을 탭하면 프로필과 풀이 기록을 볼 수 있습니다.';

  @override
  String get backToDifficulties => '난이도 선택으로 돌아가기';

  @override
  String get profileAndHistory => '프로필 및 기록';

  @override
  String get tapToAdd => '탭하여 추가';

  @override
  String get tapToSelect => '탭하여 선택';

  @override
  String get verifyEquation => '방정식 검증';

  @override
  String get undoLast => '마지막 항목 실행 취소';

  @override
  String get skipPuzzle => '도전 건너뛰기';

  @override
  String get howToPlay => '게임 방법';

  @override
  String get gameHelpText =>
      '숫자와 등호는 이미 배치되어 있습니다. 팔레트에서 연산자를 숫자 사이의 빈칸으로 드래그하여 양변의 수식을 완성하세요.\n\n완료되면 검증을 탭하세요. 사용 가능한 연산자는 난이도에 따라 다릅니다. 절댓값은 식 앞뒤에 |를 사용하고, 바닥 함수와 천장 함수는 ⌊…⌋ 및 ⌈…⌉을 사용하세요.';

  @override
  String get latexRepresentation => 'LaTeX 표기';

  @override
  String get useAllFourNumbers => '방정식을 검증하기 전에 네 개의 숫자를 모두 사용하세요.';

  @override
  String get fillBothSides => '방정식의 양변을 모두 채우세요.';

  @override
  String equationMismatch(String left, String right) {
    return '등식이 성립하지 않습니다: $left ≠ $right.';
  }

  @override
  String get equationCorrect => '정답입니다! 올바른 등식을 찾았습니다.';

  @override
  String get outOfRange => '수식의 결과가 허용 범위를 벗어났습니다.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return '연산자 “$operator”는 $difficulty 난이도에서 사용할 수 없습니다.';
  }

  @override
  String get useProvidedNumbersOnly => '도전에서 제공된 숫자만 사용하세요.';

  @override
  String get useEachNumberOnce => '네 개의 숫자를 각각 정확히 한 번씩 사용해야 합니다.';

  @override
  String get noExtraNumbers => '다른 숫자를 추가하지 말고 제공된 각 숫자를 한 번씩만 사용하세요.';

  @override
  String unrecognizedChar(String char) {
    return '인식할 수 없는 문자: “$char”.';
  }

  @override
  String get enterMathExpression => '수학 수식을 입력하세요.';

  @override
  String get negativeSqrt => '음수의 실수 제곱근은 계산할 수 없습니다.';

  @override
  String get invalidFactorial => '팩토리얼은 음이 아닌 정수에만 적용할 수 있습니다.';

  @override
  String get factorialTooLarge => '이 게임에서 팩토리얼 결과가 너무 큽니다.';

  @override
  String get divisionByZero => '0으로 나눌 수 없습니다.';

  @override
  String integerDivisionOnly(String difficulty) {
    return '$difficulty 난이도에서는 모든 나눗셈의 결과가 정수여야 합니다.';
  }

  @override
  String get notFiniteResult => '이 연산은 유한한 실수를 생성하지 않습니다.';

  @override
  String unexpectedToken(String token) {
    return '예기치 않은 토큰: “$token”.';
  }

  @override
  String get incompleteExpression => '수식이 완성되기 전에 끝났습니다.';

  @override
  String expectedNumberOrParen(String token) {
    return '숫자 또는 “(”가 필요하지만 “$token”이(가) 입력되었습니다.';
  }

  @override
  String expectedToken(String expected) {
    return '“$expected”이(가) 필요합니다.';
  }

  @override
  String get signOut => '로그아웃';

  @override
  String get solvedSolutions => '해결한 문제';

  @override
  String get noSolutionsYet => '아직 해결한 도전이 없습니다.';

  @override
  String get completePuzzlePrompt => '게임에서 방정식을 완성하여 여기에 기록하세요!';

  @override
  String numbersLabel(String numbers) {
    return '숫자: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return '$date에 해결됨';
  }

  @override
  String get saveSolutionError => '클라우드에 점수를 저장할 수 없습니다. 연결 상태를 확인하세요.';

  @override
  String get selectLanguage => '언어 선택';

  @override
  String get whatsNewTitle => 'v0.3의 새로운 기능';

  @override
  String get whatsNewEquationDiffTitle => '방정식 난이도';

  @override
  String get whatsNewEquationDiffDesc =>
      '퍼즐 난이도를 선택할 수 있습니다(어려움 및 매우 어려움 모드에는 이 옵션이 없습니다).';

  @override
  String get whatsNewDragDropTitle => '연산자 드래그 또는 탭';

  @override
  String get whatsNewDragDropDesc => '이제 탭하는 것 외에도 연산자를 방정식에 직접 드래그할 수 있습니다.';

  @override
  String get whatsNewScrollViewTitle => '스크롤 가능한 방정식 보기';

  @override
  String get whatsNewScrollViewDesc =>
      '수식이 너무 길어지면 가로로 스크롤할 수 있도록 방정식 화면이 업데이트되었습니다.';

  @override
  String get whatsNewDailyTitle => '일일 도전';

  @override
  String get whatsNewDailyDesc => '특정 연산자 제한이 있는 일일 도전이 추가되었습니다.';

  @override
  String get gotIt => '알겠습니다!';

  @override
  String get hintApplied => '힌트가 적용되었습니다! 이제 이 퍼즐의 점수가 절반으로 줄어듭니다.';

  @override
  String get dailyChallengeCompleted => '일일 도전 완료!';

  @override
  String get puzzleLoadError => '도전을 불러올 수 없습니다.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return '방정식 난이도 $rank';
  }

  @override
  String get hintTooltip => '힌트(점수 절반 감소)';

  @override
  String get hintLabel => '힌트';

  @override
  String get tapToRemove => '탭하여 제거';

  @override
  String plateDifficultyTitle(String difficulty) {
    return '퍼즐 난이도 ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      '점수에 따라 퍼즐 난이도가 자동 조정될지, 특정 레벨로 고정할지 선택하세요.';

  @override
  String get dynamicSelection => '기본 선택(동적)';

  @override
  String get dynamicSelectionDescription => '점수에 따라 퍼즐 난이도를 자동으로 조정합니다.';

  @override
  String get manualSelection => '수동 선택';

  @override
  String get manualSelectionDescription => '연습하고 싶은 풀이 레벨을 정확히 선택하세요.';

  @override
  String get continueToGame => '게임 계속하기';

  @override
  String get rankingTop10 => '상위 10위 랭킹';

  @override
  String get viewRanking => '랭킹 보기';

  @override
  String get rankingTitle => '상위 10위 • 랭킹';

  @override
  String rankingLoadError(String error) {
    return '랭킹을 불러올 수 없습니다: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return '아직 $difficulty 난이도에서 점수를 기록한 플레이어가 없습니다.';
  }

  @override
  String get youLabel => '나';

  @override
  String yourPosition(int rank, int score) {
    return '내 순위: #$rank ($score점)';
  }

  @override
  String get noScoreInDifficulty => '이 난이도에서 아직 점수가 없습니다.';

  @override
  String get dailyChallenge => '일일 도전';

  @override
  String get completed => '완료됨';

  @override
  String get playDailyChallengeAgain => '일일 도전 다시 플레이';

  @override
  String get playDailyChallenge => '일일 도전 플레이';

  @override
  String get tierEasy => '쉬움 (레벨 1–6)';

  @override
  String get tierIntermediate => '보통 (레벨 7–11)';

  @override
  String get tierHard => '어려움 (레벨 12–15)';

  @override
  String get tierVeryHard => '매우 어려움 (레벨 16–17)';

  @override
  String get tierExtreme => '익스트림 (자유 도전)';

  @override
  String get playerFallback => '플레이어';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return '도전 제한: “$operator”는 허용되지 않습니다($actual회 사용됨).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return '도전 제한: “$operator”를 정확히 $expected회 사용하세요($actual회 사용됨).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return '알 수 없는 단항 연산자: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return '알 수 없는 이항 연산자: $operator.';
  }
}
