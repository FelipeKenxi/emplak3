// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => '测试版';

  @override
  String get groupMembersTitle => '小组成员：';

  @override
  String get copyrightNotice =>
      '本项目基于 Emplake 程序开发。Walter Alexandre Carnielli 保留所有权利。';

  @override
  String get languageLabel => '语言';

  @override
  String get playerName => '玩家';

  @override
  String get settingsTitle => '设置';

  @override
  String get close => '关闭';

  @override
  String get appearance => '外观';

  @override
  String get systemTheme => '跟随系统';

  @override
  String get lightTheme => '浅色';

  @override
  String get darkTheme => '深色';

  @override
  String get textSection => '文本';

  @override
  String get textFont => '字体';

  @override
  String get fontSystem => '系统默认';

  @override
  String get fontSansSerif => '无衬线体';

  @override
  String get fontSerif => '衬线体';

  @override
  String get fontMonospace => '等宽字体';

  @override
  String get textSize => '字体大小';

  @override
  String get textExample => '示例文本';

  @override
  String get appColor => '应用颜色';

  @override
  String get seedColorHint => '选择一个主色调以生成主题配色方案。';

  @override
  String get preview => '预览';

  @override
  String get changesImmediate => '更改将立即生效。';

  @override
  String get justNow => '刚刚';

  @override
  String historyLoadError(String error) {
    return '无法加载历史记录：$error';
  }

  @override
  String get profileHelpText => '在这里您可以查看账户中所有已解出的等式。';

  @override
  String get leftSide => '左';

  @override
  String get rightSide => '右';

  @override
  String selectEquationSide(String side) {
    return '选择等式的$side侧';
  }

  @override
  String addOperator(String operator) {
    return '添加 $operator';
  }

  @override
  String get powerOperator => '幂运算';

  @override
  String get moduloOperator => '绝对值';

  @override
  String get floorOperator => '向下取整';

  @override
  String get ceilingOperator => '向上取整';

  @override
  String helloPlayer(String name) {
    return '你好，$name！';
  }

  @override
  String get tapToViewHistory => '点击此处查看您的解题历史。';

  @override
  String get yourScores => '您的得分';

  @override
  String get points => '分';

  @override
  String get chooseDifficulty => '选择难度';

  @override
  String startWithDifficulty(String difficulty) {
    return '开始 • $difficulty';
  }

  @override
  String get diffEasy => '简单';

  @override
  String get diffIntermediate => '中等';

  @override
  String get diffAdvanced => '进阶';

  @override
  String get diffHard => '困难';

  @override
  String get descEasy => '所有运算符均可用。';

  @override
  String get descIntermediate => '包含幂、平方根和阶乘。';

  @override
  String get descAdvanced => '较少的运算符集合。';

  @override
  String get descHard => '仅限基本四则运算。';

  @override
  String get help => '帮助';

  @override
  String get settings => '设置';

  @override
  String get understood => '知道了';

  @override
  String get difficultyHelpText => '选择一个难度并点击“开始”以开启新挑战。点击顶部的名字可查看您的个人资料和解题历史。';

  @override
  String get backToDifficulties => '返回难度选择';

  @override
  String get profileAndHistory => '个人资料与历史';

  @override
  String get tapToAdd => '点击添加';

  @override
  String get tapToSelect => '点击选择';

  @override
  String get verifyEquation => '验证等式';

  @override
  String get undoLast => '撤销上一项';

  @override
  String get skipPuzzle => '跳过挑战';

  @override
  String get howToPlay => '玩法说明';

  @override
  String get gameHelpText =>
      '数字和等号已经放置好。从面板中将运算符拖入数字之间的空位，在等号两侧构建表达式。\n\n完成后，点击“验证”。可用运算符随难度而变化。绝对值请在表达式前后使用 |；向下取整和向上取整请使用 ⌊…⌋ 和 ⌈…⌉。';

  @override
  String get latexRepresentation => 'LaTeX 表达式';

  @override
  String get useAllFourNumbers => '在验证等式前请使用全部四个数字。';

  @override
  String get fillBothSides => '请填写等式的两侧。';

  @override
  String equationMismatch(String left, String right) {
    return '等式不成立：$left ≠ $right。';
  }

  @override
  String get equationCorrect => '正确！您找到了一个有效的等式。';

  @override
  String get outOfRange => '表达式计算结果超出允许范围。';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return '运算符“$operator”在$difficulty难度下不可用。';
  }

  @override
  String get useProvidedNumbersOnly => '请仅使用挑战提供的数字。';

  @override
  String get useEachNumberOnce => '您必须将四个数字中的每一个恰好使用一次。';

  @override
  String get noExtraNumbers => '请将提供的每个数字恰好使用一次，不要添加其他数字。';

  @override
  String unrecognizedChar(String char) {
    return '无法识别的字符：“$char”。';
  }

  @override
  String get enterMathExpression => '请输入数学表达式。';

  @override
  String get negativeSqrt => '无法计算负数的实数平方根。';

  @override
  String get invalidFactorial => '阶乘只能应用于非负整数。';

  @override
  String get factorialTooLarge => '对于本游戏而言，阶乘结果过大。';

  @override
  String get divisionByZero => '不允许除以零。';

  @override
  String integerDivisionOnly(String difficulty) {
    return '在$difficulty难度下，每次除法的结果都必须是整数。';
  }

  @override
  String get notFiniteResult => '该运算无法产生有限实数。';

  @override
  String unexpectedToken(String token) {
    return '意外的符号：“$token”。';
  }

  @override
  String get incompleteExpression => '表达式尚未完整即已结束。';

  @override
  String expectedNumberOrParen(String token) {
    return '预期为数字或“(”，但实际为“$token”。';
  }

  @override
  String expectedToken(String expected) {
    return '预期为“$expected”。';
  }

  @override
  String get signOut => '退出登录';

  @override
  String get solvedSolutions => '已解出的题目';

  @override
  String get noSolutionsYet => '您还没有完成任何挑战。';

  @override
  String get completePuzzlePrompt => '在游戏中完成一个等式即可在此记录！';

  @override
  String numbersLabel(String numbers) {
    return '数字：$numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return '解决于 $date';
  }

  @override
  String get saveSolutionError => '无法将得分保存到云端，请检查网络连接。';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get whatsNewTitle => 'v0.3 更新内容';

  @override
  String get whatsNewEquationDiffTitle => '等式难度';

  @override
  String get whatsNewEquationDiffDesc => '可选择题目难度（进阶和困难模式不包含此选项）。';

  @override
  String get whatsNewDragDropTitle => '拖拽或点击运算符';

  @override
  String get whatsNewDragDropDesc => '现在除了点击之外，您还可以将运算符直接拖入等式中。';

  @override
  String get whatsNewScrollViewTitle => '可滚动的等式视图';

  @override
  String get whatsNewScrollViewDesc => '更新了等式显示方式，当算式过长时支持横向滚动。';

  @override
  String get whatsNewDailyTitle => '每日挑战';

  @override
  String get whatsNewDailyDesc => '新增带有特定运算符限制的每日挑战。';

  @override
  String get gotIt => '知道了！';

  @override
  String get hintApplied => '已使用提示！本题得分将减半。';

  @override
  String get dailyChallengeCompleted => '每日挑战已完成！';

  @override
  String get puzzleLoadError => '无法加载挑战。';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return '等式难度 $rank';
  }

  @override
  String get hintTooltip => '提示（得分减半）';

  @override
  String get hintLabel => '提示';

  @override
  String get tapToRemove => '点击移除';

  @override
  String plateDifficultyTitle(String difficulty) {
    return '题目难度（$difficulty）';
  }

  @override
  String get plateDifficultyDescription => '选择题目难度随得分动态调整，或固定为特定等级。';

  @override
  String get dynamicSelection => '默认选择（动态）';

  @override
  String get dynamicSelectionDescription => '根据您的积分自动调整题目难度。';

  @override
  String get manualSelection => '手动选择';

  @override
  String get manualSelectionDescription => '精确选择您想要练习的解答等级。';

  @override
  String get continueToGame => '继续游戏';

  @override
  String get rankingTop10 => '前 10 名排行榜';

  @override
  String get viewRanking => '查看排行榜';

  @override
  String get rankingTitle => '前 10 名 • 排行榜';

  @override
  String rankingLoadError(String error) {
    return '无法加载排行榜：$error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return '暂无玩家在$difficulty难度下得分。';
  }

  @override
  String get youLabel => '您';

  @override
  String yourPosition(int rank, int score) {
    return '您的排名：第 $rank 名（$score 分）';
  }

  @override
  String get noScoreInDifficulty => '您尚未在该难度下获得积分。';

  @override
  String get dailyChallenge => '每日挑战';

  @override
  String get completed => '已完成';

  @override
  String get playDailyChallengeAgain => '再次游玩每日挑战';

  @override
  String get playDailyChallenge => '开始每日挑战';

  @override
  String get tierEasy => '简单（等级 1–6）';

  @override
  String get tierIntermediate => '中等（等级 7–11）';

  @override
  String get tierHard => '困难（等级 12–15）';

  @override
  String get tierVeryHard => '极难（等级 16–17）';

  @override
  String get tierExtreme => '极限（自由挑战）';

  @override
  String get playerFallback => '玩家';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return '挑战限制：不允许使用“$operator”（已使用 $actual 次）。';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return '挑战限制：请恰好使用 $expected 个“$operator”（您使用了 $actual 个）。';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return '未知的一元运算符：$operator。';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return '未知的二元运算符：$operator。';
  }
}
