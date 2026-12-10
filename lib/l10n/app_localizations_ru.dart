// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'Бета-версия';

  @override
  String get groupMembersTitle => 'Участники группы:';

  @override
  String get copyrightNotice =>
      'Проект основан на программе Emplake. Все права принадлежат Вальтеру Александре Карниелли.';

  @override
  String get languageLabel => 'Язык';

  @override
  String get playerName => 'Игрок';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get close => 'Закрыть';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get systemTheme => 'Как в системе';

  @override
  String get lightTheme => 'Светлая';

  @override
  String get darkTheme => 'Тёмная';

  @override
  String get textSection => 'Текст';

  @override
  String get textFont => 'Шрифт текста';

  @override
  String get fontSystem => 'Системный';

  @override
  String get fontSansSerif => 'Без засечек';

  @override
  String get fontSerif => 'С засечками';

  @override
  String get fontMonospace => 'Моноширинный';

  @override
  String get textSize => 'Размер текста';

  @override
  String get textExample => 'Пример текста';

  @override
  String get appColor => 'Цвет приложения';

  @override
  String get seedColorHint =>
      'Выберите основной цвет для создания палитры темы.';

  @override
  String get preview => 'Предпросмотр';

  @override
  String get changesImmediate => 'Изменения применяются немедленно.';

  @override
  String get justNow => 'Только что';

  @override
  String historyLoadError(String error) {
    return 'Не удалось загрузить историю: $error';
  }

  @override
  String get profileHelpText =>
      'Здесь отображаются все уравнения, решённые в вашей учётной записи.';

  @override
  String get leftSide => 'левую';

  @override
  String get rightSide => 'правую';

  @override
  String selectEquationSide(String side) {
    return 'Выберите $side часть уравнения';
  }

  @override
  String addOperator(String operator) {
    return 'Добавить $operator';
  }

  @override
  String get powerOperator => 'степень';

  @override
  String get moduloOperator => 'модуль';

  @override
  String get floorOperator => 'округление вниз';

  @override
  String get ceilingOperator => 'округление вверх';

  @override
  String helloPlayer(String name) {
    return 'Привет, $name!';
  }

  @override
  String get tapToViewHistory =>
      'Нажмите здесь, чтобы просмотреть историю решений.';

  @override
  String get yourScores => 'Ваши очки';

  @override
  String get points => 'очк.';

  @override
  String get chooseDifficulty => 'Выберите сложность';

  @override
  String startWithDifficulty(String difficulty) {
    return 'Начать • $difficulty';
  }

  @override
  String get diffEasy => 'Лёгкий';

  @override
  String get diffIntermediate => 'Средний';

  @override
  String get diffAdvanced => 'Продвинутый';

  @override
  String get diffHard => 'Сложный';

  @override
  String get descEasy => 'Доступны все операторы.';

  @override
  String get descIntermediate => 'Включает степени, корни и факториал.';

  @override
  String get descAdvanced => 'Сокращённый набор операторов.';

  @override
  String get descHard => 'Только базовые операции.';

  @override
  String get help => 'Справка';

  @override
  String get settings => 'Настройки';

  @override
  String get understood => 'Понятно';

  @override
  String get difficultyHelpText =>
      'Выберите уровень сложности и нажмите «Начать», чтобы приступить к новому заданию. Нажмите на своё имя вверху, чтобы открыть профиль и историю решений.';

  @override
  String get backToDifficulties => 'Назад к выбору сложности';

  @override
  String get profileAndHistory => 'Профиль и история';

  @override
  String get tapToAdd => 'Нажмите, чтобы добавить';

  @override
  String get tapToSelect => 'Нажмите, чтобы выбрать';

  @override
  String get verifyEquation => 'Проверить уравнение';

  @override
  String get undoLast => 'Отменить последний элемент';

  @override
  String get skipPuzzle => 'Пропустить задание';

  @override
  String get howToPlay => 'Как играть';

  @override
  String get gameHelpText =>
      'Числа и знак равенства уже расставлены. Перетаскивайте операторы с панели в промежутки между числами, чтобы составить выражение с каждой стороны.\n\nЗакончив, нажмите «Проверить». Доступные операторы зависят от сложности. Для модуля используйте | до и после выражения; для округления вниз и вверх используйте ⌊…⌋ и ⌈…⌉.';

  @override
  String get latexRepresentation => 'Запись в LaTeX';

  @override
  String get useAllFourNumbers =>
      'Используйте все четыре числа перед проверкой уравнения.';

  @override
  String get fillBothSides => 'Заполните обе части уравнения.';

  @override
  String equationMismatch(String left, String right) {
    return 'Равенство не выполняется: $left ≠ $right.';
  }

  @override
  String get equationCorrect => 'Верно! Вы нашли правильное равенство.';

  @override
  String get outOfRange => 'Выражение даёт значение вне допустимого диапазона.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'Оператор «$operator» недоступен на уровне «$difficulty».';
  }

  @override
  String get useProvidedNumbersOnly =>
      'Используйте только числа, данные в задании.';

  @override
  String get useEachNumberOnce =>
      'Необходимо использовать каждое из четырёх чисел ровно один раз.';

  @override
  String get noExtraNumbers =>
      'Используйте каждое данное число ровно один раз, не добавляя других чисел.';

  @override
  String unrecognizedChar(String char) {
    return 'Нераспознанный символ: «$char».';
  }

  @override
  String get enterMathExpression => 'Введите математическое выражение.';

  @override
  String get negativeSqrt =>
      'Невозможно вычислить действительный квадратный корень из отрицательного числа.';

  @override
  String get invalidFactorial =>
      'Факториал применим только к неотрицательным целым числам.';

  @override
  String get factorialTooLarge =>
      'Результат факториала слишком велик для этой игры.';

  @override
  String get divisionByZero => 'Деление на ноль запрещено.';

  @override
  String integerDivisionOnly(String difficulty) {
    return 'На уровне «$difficulty» каждое деление должно давать целое число.';
  }

  @override
  String get notFiniteResult =>
      'Операция не даёт конечного действительного числа.';

  @override
  String unexpectedToken(String token) {
    return 'Неожиданный символ: «$token».';
  }

  @override
  String get incompleteExpression => 'Выражение завершилось до его окончания.';

  @override
  String expectedNumberOrParen(String token) {
    return 'Ожидалось число или «(», но найдено «$token».';
  }

  @override
  String expectedToken(String expected) {
    return 'Ожидалось «$expected».';
  }

  @override
  String get signOut => 'Выйти';

  @override
  String get solvedSolutions => 'Решённые задачи';

  @override
  String get noSolutionsYet => 'Вы ещё не решили ни одного задания.';

  @override
  String get completePuzzlePrompt =>
      'Решите уравнение в игре, чтобы сохранить его здесь!';

  @override
  String numbersLabel(String numbers) {
    return 'Числа: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return 'Решено $date';
  }

  @override
  String get saveSolutionError =>
      'Не удалось сохранить результат в облаке. Проверьте подключение.';

  @override
  String get selectLanguage => 'Выбрать язык';

  @override
  String get whatsNewTitle => 'Что нового в версии 0.3';

  @override
  String get whatsNewEquationDiffTitle => 'Сложность уравнений';

  @override
  String get whatsNewEquationDiffDesc =>
      'Выбирайте сложность головоломок (в режимах «Продвинутый» и «Сложный» эта опция отсутствует).';

  @override
  String get whatsNewDragDropTitle => 'Перетаскивание или нажатие операторов';

  @override
  String get whatsNewDragDropDesc =>
      'Теперь операторы можно не только нажимать, но и перетаскивать прямо в уравнение.';

  @override
  String get whatsNewScrollViewTitle => 'Прокрутка уравнения';

  @override
  String get whatsNewScrollViewDesc =>
      'Обновлено отображение уравнения с горизонтальной прокруткой для длинных выражений.';

  @override
  String get whatsNewDailyTitle => 'Ежедневное испытание';

  @override
  String get whatsNewDailyDesc =>
      'Добавлено ежедневное испытание с особыми ограничениями на операторы.';

  @override
  String get gotIt => 'Понятно!';

  @override
  String get hintApplied =>
      'Подсказка применена! Теперь за эту задачу начисляется половина очков.';

  @override
  String get dailyChallengeCompleted => 'Ежедневное испытание завершено!';

  @override
  String get puzzleLoadError => 'Не удалось загрузить задание.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'Сложность уравнения $rank';
  }

  @override
  String get hintTooltip => 'Подсказка (уменьшает очки вдвое)';

  @override
  String get hintLabel => 'Подсказка';

  @override
  String get tapToRemove => 'Нажмите, чтобы удалить';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'Сложность головоломки ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'Выберите, должна ли сложность подстраиваться под ваш счёт или быть фиксированной.';

  @override
  String get dynamicSelection => 'По умолчанию (динамическая)';

  @override
  String get dynamicSelectionDescription =>
      'Автоматически подбирает сложность задач в соответствии с вашими очками.';

  @override
  String get manualSelection => 'Ручной выбор';

  @override
  String get manualSelectionDescription =>
      'Выберите конкретный уровень решений для тренировки.';

  @override
  String get continueToGame => 'Перейти к игре';

  @override
  String get rankingTop10 => 'Рейтинг Топ-10';

  @override
  String get viewRanking => 'Смотреть рейтинг';

  @override
  String get rankingTitle => 'Топ-10 • Рейтинг';

  @override
  String rankingLoadError(String error) {
    return 'Не удалось загрузить рейтинг: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return 'На уровне «$difficulty» ещё никто не набрал очков.';
  }

  @override
  String get youLabel => 'Вы';

  @override
  String yourPosition(int rank, int score) {
    return 'Ваша позиция: #$rank ($score очк.)';
  }

  @override
  String get noScoreInDifficulty =>
      'У вас ещё нет очков на этом уровне сложности.';

  @override
  String get dailyChallenge => 'Ежедневное испытание';

  @override
  String get completed => 'Выполнено';

  @override
  String get playDailyChallengeAgain => 'Сыграть в ежедневное испытание снова';

  @override
  String get playDailyChallenge => 'Играть в ежедневное испытание';

  @override
  String get tierEasy => 'Лёгкий (Уровень 1–6)';

  @override
  String get tierIntermediate => 'Средний (Уровень 7–11)';

  @override
  String get tierHard => 'Сложный (Уровень 12–15)';

  @override
  String get tierVeryHard => 'Очень сложный (Уровень 16–17)';

  @override
  String get tierExtreme => 'Экстремальный (Свободное испытание)';

  @override
  String get playerFallback => 'Игрок';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'Ограничение испытания: оператор «$operator» запрещён (использовано $actual раз).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'Ограничение испытания: используйте ровно $expected «$operator» (вы использовали $actual).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'Неизвестный унарный оператор: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'Неизвестный бинарный оператор: $operator.';
  }
}
