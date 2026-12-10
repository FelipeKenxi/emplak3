// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'Versión beta';

  @override
  String get groupMembersTitle => 'Miembros del grupo:';

  @override
  String get copyrightNotice =>
      'Proyecto basado en el programa Emplake. Todos los derechos reservados a Walter Alexandre Carnielli.';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get playerName => 'Jugador';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get close => 'Cerrar';

  @override
  String get appearance => 'Apariencia';

  @override
  String get systemTheme => 'Predeterminado del dispositivo';

  @override
  String get lightTheme => 'Claro';

  @override
  String get darkTheme => 'Oscuro';

  @override
  String get textSection => 'Texto';

  @override
  String get textFont => 'Fuente del texto';

  @override
  String get fontSystem => 'Predeterminada del sistema';

  @override
  String get fontSansSerif => 'Sans serif';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMonospace => 'Monoespaciada';

  @override
  String get textSize => 'Tamaño del texto';

  @override
  String get textExample => 'Texto de ejemplo';

  @override
  String get appColor => 'Color de la aplicación';

  @override
  String get seedColorHint =>
      'Elige un color base para generar la paleta del tema.';

  @override
  String get preview => 'Vista previa';

  @override
  String get changesImmediate => 'Los cambios se aplican de inmediato.';

  @override
  String get justNow => 'Hace un momento';

  @override
  String historyLoadError(String error) {
    return 'No se pudo cargar el historial: $error';
  }

  @override
  String get profileHelpText =>
      'Aquí puedes ver todas las ecuaciones que has resuelto en tu cuenta.';

  @override
  String get leftSide => 'izquierdo';

  @override
  String get rightSide => 'derecho';

  @override
  String selectEquationSide(String side) {
    return 'Selecciona el lado $side de la ecuación';
  }

  @override
  String addOperator(String operator) {
    return 'Añadir $operator';
  }

  @override
  String get powerOperator => 'potencia';

  @override
  String get moduloOperator => 'módulo';

  @override
  String get floorOperator => 'piso';

  @override
  String get ceilingOperator => 'techo';

  @override
  String helloPlayer(String name) {
    return '¡Hola, $name!';
  }

  @override
  String get tapToViewHistory =>
      'Toca aquí para ver tu historial de soluciones.';

  @override
  String get yourScores => 'Tus puntuaciones';

  @override
  String get points => 'puntos';

  @override
  String get chooseDifficulty => 'Elige una dificultad';

  @override
  String startWithDifficulty(String difficulty) {
    return 'Empezar • $difficulty';
  }

  @override
  String get diffEasy => 'Fácil';

  @override
  String get diffIntermediate => 'Intermedio';

  @override
  String get diffAdvanced => 'Avanzado';

  @override
  String get diffHard => 'Difícil';

  @override
  String get descEasy => 'Todos los operadores disponibles.';

  @override
  String get descIntermediate => 'Incluye potencias, raíces y factorial.';

  @override
  String get descAdvanced => 'Un conjunto más reducido de operadores.';

  @override
  String get descHard => 'Solo operaciones básicas.';

  @override
  String get help => 'Ayuda';

  @override
  String get settings => 'Ajustes';

  @override
  String get understood => 'Entendido';

  @override
  String get difficultyHelpText =>
      'Elige una dificultad y toca Empezar para iniciar un nuevo desafío. Toca tu nombre en la parte superior para ver tu perfil y tu historial de soluciones.';

  @override
  String get backToDifficulties => 'Volver a dificultades';

  @override
  String get profileAndHistory => 'Perfil e historial';

  @override
  String get tapToAdd => 'Toca para añadir';

  @override
  String get tapToSelect => 'Toca para seleccionar';

  @override
  String get verifyEquation => 'Verificar ecuación';

  @override
  String get undoLast => 'Deshacer último elemento';

  @override
  String get skipPuzzle => 'Saltar desafío';

  @override
  String get howToPlay => 'Cómo jugar';

  @override
  String get gameHelpText =>
      'Los números y el signo de igualdad ya están colocados. Arrastra los operadores desde la paleta a los huecos entre los números para construir una expresión en cada lado.\n\nCuando termines, toca Verificar. Los operadores disponibles varían según la dificultad. Para el valor absoluto, usa | antes y después de la expresión; para la función piso y techo, usa ⌊…⌋ y ⌈…⌉.';

  @override
  String get latexRepresentation => 'Representación en LaTeX';

  @override
  String get useAllFourNumbers =>
      'Usa los cuatro números antes de verificar la ecuación.';

  @override
  String get fillBothSides => 'Rellena ambos lados de la ecuación.';

  @override
  String equationMismatch(String left, String right) {
    return 'La igualdad no se cumple: $left ≠ $right.';
  }

  @override
  String get equationCorrect =>
      '¡Correcto! Has encontrado una igualdad válida.';

  @override
  String get outOfRange =>
      'La expresión produce un valor fuera del rango permitido.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'El operador “$operator” no está disponible en el nivel $difficulty.';
  }

  @override
  String get useProvidedNumbersOnly =>
      'Usa solo los números proporcionados por el desafío.';

  @override
  String get useEachNumberOnce =>
      'Debes usar cada uno de los cuatro números exactamente una vez.';

  @override
  String get noExtraNumbers =>
      'Usa cada número proporcionado exactamente una vez, sin añadir otros números.';

  @override
  String unrecognizedChar(String char) {
    return 'Carácter no reconocido: “$char”.';
  }

  @override
  String get enterMathExpression => 'Introduce una expresión matemática.';

  @override
  String get negativeSqrt =>
      'No se puede calcular la raíz cuadrada real de un número negativo.';

  @override
  String get invalidFactorial =>
      'El factorial solo se puede aplicar a números enteros no negativos.';

  @override
  String get factorialTooLarge =>
      'El resultado del factorial es demasiado grande para este juego.';

  @override
  String get divisionByZero => 'No se permite la división por cero.';

  @override
  String integerDivisionOnly(String difficulty) {
    return 'En el nivel $difficulty, cada división debe dar como resultado un número entero.';
  }

  @override
  String get notFiniteResult =>
      'La operación no produce un número real finito.';

  @override
  String unexpectedToken(String token) {
    return 'Token inesperado: “$token”.';
  }

  @override
  String get incompleteExpression =>
      'La expresión terminó antes de completarse.';

  @override
  String expectedNumberOrParen(String token) {
    return 'Se esperaba un número o “(”, pero se encontró “$token”.';
  }

  @override
  String expectedToken(String expected) {
    return 'Se esperaba “$expected”.';
  }

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get solvedSolutions => 'Soluciones completadas';

  @override
  String get noSolutionsYet => 'Todavía no has resolvido ningún reto.';

  @override
  String get completePuzzlePrompt =>
      '¡Completa una ecuación en el juego para registrarla aquí!';

  @override
  String numbersLabel(String numbers) {
    return 'Números: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return 'Resuelto el $date';
  }

  @override
  String get saveSolutionError =>
      'No se pudo guardar tu puntuación en la nube. Comprueba tu conexión.';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get whatsNewTitle => 'Novedades en la v0.3';

  @override
  String get whatsNewEquationDiffTitle => 'Dificultad de la ecuación';

  @override
  String get whatsNewEquationDiffDesc =>
      'Elige la dificultad del acertijo (los modos Avanzado y Difícil no tienen esta opción).';

  @override
  String get whatsNewDragDropTitle => 'Arrastra o toca operadores';

  @override
  String get whatsNewDragDropDesc =>
      'Ahora puedes arrastrar los operadores directamente a la ecuación además de tocarlos.';

  @override
  String get whatsNewScrollViewTitle => 'Vista de ecuación desplazable';

  @override
  String get whatsNewScrollViewDesc =>
      'Visualización de ecuaciones actualizada que se desplaza horizontalmente si es demasiado ancha.';

  @override
  String get whatsNewDailyTitle => 'Reto diario';

  @override
  String get whatsNewDailyDesc =>
      'Se añadió un reto diario con restricciones de operadores específicas.';

  @override
  String get gotIt => '¡Entendido!';

  @override
  String get hintApplied =>
      '¡Pista aplicada! Este acertijo ahora valdrá la mitad de puntos.';

  @override
  String get dailyChallengeCompleted => '¡Reto diario completado!';

  @override
  String get puzzleLoadError => 'No se pudo cargar el reto.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'Dificultad de la ecuación $rank';
  }

  @override
  String get hintTooltip => 'Pista (reduce los puntos a la mitad)';

  @override
  String get hintLabel => 'Pista';

  @override
  String get tapToRemove => 'Toca para eliminar';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'Dificultad del acertijo ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'Elige si los acertijos se adaptan a tu puntuación o fijan un nivel específico.';

  @override
  String get dynamicSelection => 'Selección predeterminada (dinámica)';

  @override
  String get dynamicSelectionDescription =>
      'Ajusta automáticamente la dificultad del acertijo según tus puntos.';

  @override
  String get manualSelection => 'Selección manual';

  @override
  String get manualSelectionDescription =>
      'Elige exactamente qué nivel de solución quieres practicar.';

  @override
  String get continueToGame => 'Continuar al juego';

  @override
  String get rankingTop10 => 'Top 10 de clasificación';

  @override
  String get viewRanking => 'Ver clasificación';

  @override
  String get rankingTitle => 'Top 10 • Clasificación';

  @override
  String rankingLoadError(String error) {
    return 'No se pudo cargar la clasificación: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return 'Ningún jugador ha puntuado en $difficulty todavía.';
  }

  @override
  String get youLabel => 'Tú';

  @override
  String yourPosition(int rank, int score) {
    return 'Tu posición: #$rank ($score pts)';
  }

  @override
  String get noScoreInDifficulty =>
      'Todavía no has puntuado en esta dificultad.';

  @override
  String get dailyChallenge => 'Reto diario';

  @override
  String get completed => 'Completado';

  @override
  String get playDailyChallengeAgain => 'Jugar al reto diario otra vez';

  @override
  String get playDailyChallenge => 'Jugar al reto diario';

  @override
  String get tierEasy => 'Fácil (Nivel 1–6)';

  @override
  String get tierIntermediate => 'Intermedio (Nivel 7–11)';

  @override
  String get tierHard => 'Difícil (Nivel 12–15)';

  @override
  String get tierVeryHard => 'Muy difícil (Nivel 16–17)';

  @override
  String get tierExtreme => 'Extremo (Reto libre)';

  @override
  String get playerFallback => 'Jugador';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'Restricción del reto: \"$operator\" no está permitido (se usó $actual veces).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    String _temp0 = intl.Intl.pluralLogic(
      expected,
      locale: localeName,
      other: '$expected \"$operator\"',
      one: '1 \"$operator\"',
    );
    String _temp1 = intl.Intl.pluralLogic(
      actual,
      locale: localeName,
      other: '$actual',
      one: '1',
    );
    return 'Restricción del desafío: usa exactamente $_temp0 (usaste $_temp1).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'Operador unario desconocido: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'Operador binario desconocido: $operator.';
  }
}
