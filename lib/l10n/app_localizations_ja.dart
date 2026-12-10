// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'ベータ版';

  @override
  String get groupMembersTitle => 'グループメンバー：';

  @override
  String get copyrightNotice =>
      'Emplakeプログラムに基づくプロジェクト。全著作権はWalter Alexandre Carnielliに帰属します。';

  @override
  String get languageLabel => '言語';

  @override
  String get playerName => 'プレイヤー';

  @override
  String get settingsTitle => '設定';

  @override
  String get close => '閉じる';

  @override
  String get appearance => '外観';

  @override
  String get systemTheme => 'デバイスのデフォルト';

  @override
  String get lightTheme => 'ライト';

  @override
  String get darkTheme => 'ダーク';

  @override
  String get textSection => 'テキスト';

  @override
  String get textFont => 'フォント';

  @override
  String get fontSystem => 'システムデフォルト';

  @override
  String get fontSansSerif => 'サンセリフ';

  @override
  String get fontSerif => 'セリフ';

  @override
  String get fontMonospace => '等幅';

  @override
  String get textSize => '文字サイズ';

  @override
  String get textExample => 'サンプルテキスト';

  @override
  String get appColor => 'アプリのカラー';

  @override
  String get seedColorHint => 'テーマパレットを生成するためのベースカラーを選択してください。';

  @override
  String get preview => 'プレビュー';

  @override
  String get changesImmediate => '変更はすぐに適用されます。';

  @override
  String get justNow => 'たった今';

  @override
  String historyLoadError(String error) {
    return '履歴を読み込めませんでした：$error';
  }

  @override
  String get profileHelpText => 'ここではアカウントで解いたすべての数式を確認できます。';

  @override
  String get leftSide => '左';

  @override
  String get rightSide => '右';

  @override
  String selectEquationSide(String side) {
    return '数式の$side辺を選択';
  }

  @override
  String addOperator(String operator) {
    return '$operatorを追加';
  }

  @override
  String get powerOperator => '累乗';

  @override
  String get moduloOperator => '絶対値';

  @override
  String get floorOperator => '床関数';

  @override
  String get ceilingOperator => '天井関数';

  @override
  String helloPlayer(String name) {
    return 'こんにちは、$nameさん！';
  }

  @override
  String get tapToViewHistory => 'ここをタップして解答履歴を表示します。';

  @override
  String get yourScores => 'あなたのスコア';

  @override
  String get points => 'ポイント';

  @override
  String get chooseDifficulty => '難易度を選択';

  @override
  String startWithDifficulty(String difficulty) {
    return '開始 • $difficulty';
  }

  @override
  String get diffEasy => '初級';

  @override
  String get diffIntermediate => '中級';

  @override
  String get diffAdvanced => '上級';

  @override
  String get diffHard => '達人';

  @override
  String get descEasy => 'すべての演算子が使用可能です。';

  @override
  String get descIntermediate => '累乗、平方根、階乗が含まれます。';

  @override
  String get descAdvanced => '使用できる演算子が少なくなります。';

  @override
  String get descHard => '基本演算のみ使用可能です。';

  @override
  String get help => 'ヘルプ';

  @override
  String get settings => '設定';

  @override
  String get understood => '了解';

  @override
  String get difficultyHelpText =>
      '難易度を選択し、「開始」をタップして新しいチャレンジを始めます。上部の名前をタップするとプロフィールと解答履歴を表示できます。';

  @override
  String get backToDifficulties => '難易度選択に戻る';

  @override
  String get profileAndHistory => 'プロフィールと履歴';

  @override
  String get tapToAdd => 'タップして追加';

  @override
  String get tapToSelect => 'タップして選択';

  @override
  String get verifyEquation => '数式を検証';

  @override
  String get undoLast => '最後の項目を元に戻す';

  @override
  String get skipPuzzle => 'チャレンジをスキップ';

  @override
  String get howToPlay => '遊び方';

  @override
  String get gameHelpText =>
      '数字と等号はすでに配置されています。パレットから演算子を数字の間のスペースにドラッグして、両辺の式を作成してください。\n\n完成したら「検証」をタップします。使用できる演算子は難易度によって異なります。絶対値には式の前後に | を使用し、床関数と天井関数には ⌊…⌋ と ⌈…⌉ を使用します。';

  @override
  String get latexRepresentation => 'LaTeX表記';

  @override
  String get useAllFourNumbers => '数式を検証する前に4つの数字すべてを使用してください。';

  @override
  String get fillBothSides => '数式の両辺を入力してください。';

  @override
  String equationMismatch(String left, String right) {
    return '等式が成り立ちません：$left ≠ $right。';
  }

  @override
  String get equationCorrect => '正解！有効な等式が見つかりました。';

  @override
  String get outOfRange => '式の計算結果が許容範囲を超えています。';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return '演算子「$operator」は$difficultyレベルでは使用できません。';
  }

  @override
  String get useProvidedNumbersOnly => 'チャレンジで提供された数字のみを使用してください。';

  @override
  String get useEachNumberOnce => '4つの数字をそれぞれ1回ずつ使用する必要があります。';

  @override
  String get noExtraNumbers => '他の数字を追加せず、提供された各数字を1回ずつ使用してください。';

  @override
  String unrecognizedChar(String char) {
    return '認識できない文字：「$char」。';
  }

  @override
  String get enterMathExpression => '数式を入力してください。';

  @override
  String get negativeSqrt => '負の数の実数平方根は計算できません。';

  @override
  String get invalidFactorial => '階乗は非負整数にのみ適用できます。';

  @override
  String get factorialTooLarge => 'このゲームでは階乗の結果が大きすぎます。';

  @override
  String get divisionByZero => 'ゼロによる除算は許可されていません。';

  @override
  String integerDivisionOnly(String difficulty) {
    return '$difficultyレベルでは、すべての除算の結果が整数になる必要があります。';
  }

  @override
  String get notFiniteResult => 'この演算は有限の実数を生成しません。';

  @override
  String unexpectedToken(String token) {
    return '予期しないトークン：「$token」。';
  }

  @override
  String get incompleteExpression => '式が完成する前に終了しました。';

  @override
  String expectedNumberOrParen(String token) {
    return '数字または「(」が必要ですが、「$token」が見つかりました。';
  }

  @override
  String expectedToken(String expected) {
    return '「$expected」が必要です。';
  }

  @override
  String get signOut => 'サインアウト';

  @override
  String get solvedSolutions => '解決済みの問題';

  @override
  String get noSolutionsYet => 'まだチャレンジを解いていません。';

  @override
  String get completePuzzlePrompt => 'ゲームで数式を完成させてここに記録しましょう！';

  @override
  String numbersLabel(String numbers) {
    return '数字：$numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return '$dateに解決';
  }

  @override
  String get saveSolutionError => 'スコアをクラウドに保存できませんでした。接続を確認してください。';

  @override
  String get selectLanguage => '言語を選択';

  @override
  String get whatsNewTitle => 'v0.3の新機能';

  @override
  String get whatsNewEquationDiffTitle => '数式の難易度';

  @override
  String get whatsNewEquationDiffDesc =>
      'パズルの難易度を選択できます（上級および達人モードにはこのオプションはありません）。';

  @override
  String get whatsNewDragDropTitle => '演算子のドラッグまたはタップ';

  @override
  String get whatsNewDragDropDesc => 'タップに加えて、演算子を数式へ直接ドラッグできるようになりました。';

  @override
  String get whatsNewScrollViewTitle => 'スクロール可能な数式表示';

  @override
  String get whatsNewScrollViewDesc => '数式が長くなった場合に横スクロールできるよう表示を更新しました。';

  @override
  String get whatsNewDailyTitle => 'デイリーチャレンジ';

  @override
  String get whatsNewDailyDesc => '特定の演算子制限があるデイリーチャレンジを追加しました。';

  @override
  String get gotIt => '了解！';

  @override
  String get hintApplied => 'ヒントを適用しました！このパズルの獲得ポイントは半分になります。';

  @override
  String get dailyChallengeCompleted => 'デイリーチャレンジ完了！';

  @override
  String get puzzleLoadError => 'チャレンジを読み込めませんでした。';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return '数式の難易度 $rank';
  }

  @override
  String get hintTooltip => 'ヒント（ポイントが半分になります）';

  @override
  String get hintLabel => 'ヒント';

  @override
  String get tapToRemove => 'タップして削除';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'パズルの難易度（$difficulty）';
  }

  @override
  String get plateDifficultyDescription =>
      'スコアに応じて難易度を自動調整するか、特定のレベルに固定するかを選択します。';

  @override
  String get dynamicSelection => 'デフォルト選択（動的）';

  @override
  String get dynamicSelectionDescription => 'ポイントに応じてパズルの難易度を自動的に調整します。';

  @override
  String get manualSelection => '手動選択';

  @override
  String get manualSelectionDescription => '練習したい解答レベルを正確に選択します。';

  @override
  String get continueToGame => 'ゲームへ進む';

  @override
  String get rankingTop10 => 'トップ10ランキング';

  @override
  String get viewRanking => 'ランキングを見る';

  @override
  String get rankingTitle => 'トップ10 • ランキング';

  @override
  String rankingLoadError(String error) {
    return 'ランキングを読み込めませんでした：$error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return '$difficultyではまだスコアを記録したプレイヤーがいません。';
  }

  @override
  String get youLabel => 'あなた';

  @override
  String yourPosition(int rank, int score) {
    return 'あなたの順位：#$rank（$scoreポイント）';
  }

  @override
  String get noScoreInDifficulty => 'この難易度ではまだスコアがありません。';

  @override
  String get dailyChallenge => 'デイリーチャレンジ';

  @override
  String get completed => '完了';

  @override
  String get playDailyChallengeAgain => 'デイリーチャレンジをもう一度プレイ';

  @override
  String get playDailyChallenge => 'デイリーチャレンジをプレイ';

  @override
  String get tierEasy => '初級（レベル 1–6）';

  @override
  String get tierIntermediate => '中級（レベル 7–11）';

  @override
  String get tierHard => '上級（レベル 12–15）';

  @override
  String get tierVeryHard => '最上級（レベル 16–17）';

  @override
  String get tierExtreme => 'エクストリーム（フリーチャレンジ）';

  @override
  String get playerFallback => 'プレイヤー';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'チャレンジ制限：「$operator」は使用できません（$actual回使用）。';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'チャレンジ制限：「$operator」をちょうど$expected回使用してください（現在$actual回）。';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return '不明な単項演算子：$operator。';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return '不明な二項演算子：$operator。';
  }
}
