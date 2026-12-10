// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Javanese (`jv`).
class AppLocalizationsJv extends AppLocalizations {
  AppLocalizationsJv([String locale = 'jv']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'Versi beta';

  @override
  String get groupMembersTitle => 'Anggota klompok:';

  @override
  String get copyrightNotice =>
      'Proyek adhedhasar program Emplake. Kabeh hak dilindhungi dening Walter Alexandre Carnielli.';

  @override
  String get languageLabel => 'Basa';

  @override
  String get playerName => 'Pamain';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get close => 'Tutup';

  @override
  String get appearance => 'Tampilan';

  @override
  String get systemTheme => 'Gawan piranti';

  @override
  String get lightTheme => 'Padhang';

  @override
  String get darkTheme => 'Peteng';

  @override
  String get textSection => 'Teks';

  @override
  String get textFont => 'Font teks';

  @override
  String get fontSystem => 'Gawan sistem';

  @override
  String get fontSansSerif => 'Sans serif';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMonospace => 'Monospace';

  @override
  String get textSize => 'Ukuran teks';

  @override
  String get textExample => 'Tuladha teks';

  @override
  String get appColor => 'Werna aplikasi';

  @override
  String get seedColorHint => 'Pilih werna utama kanggo nggawe palet tema.';

  @override
  String get preview => 'Pratinjau';

  @override
  String get changesImmediate => 'Owah-owahan langsung ditrapake.';

  @override
  String get justNow => 'Nembe wae';

  @override
  String historyLoadError(String error) {
    return 'Ora bisa ngemot riwayat: $error';
  }

  @override
  String get profileHelpText =>
      'Ing kene sampeyan bisa ndeleng kabeh persamaan sing wis dirampungake ing akun sampeyan.';

  @override
  String get leftSide => 'kiwa';

  @override
  String get rightSide => 'tengen';

  @override
  String selectEquationSide(String side) {
    return 'Pilih sisih $side persamaan';
  }

  @override
  String addOperator(String operator) {
    return 'Tambah $operator';
  }

  @override
  String get powerOperator => 'pangkat';

  @override
  String get moduloOperator => 'nilai mutlak';

  @override
  String get floorOperator => 'floor';

  @override
  String get ceilingOperator => 'ceiling';

  @override
  String helloPlayer(String name) {
    return 'Halo, $name!';
  }

  @override
  String get tapToViewHistory =>
      'Tutul ing kene kanggo ndeleng riwayat solusi sampeyan.';

  @override
  String get yourScores => 'Skor sampeyan';

  @override
  String get points => 'poin';

  @override
  String get chooseDifficulty => 'Pilih tingkat kesulitan';

  @override
  String startWithDifficulty(String difficulty) {
    return 'Wiwiti • $difficulty';
  }

  @override
  String get diffEasy => 'Gampang';

  @override
  String get diffIntermediate => 'Sedhengan';

  @override
  String get diffAdvanced => 'Lanjutan';

  @override
  String get diffHard => 'Angel';

  @override
  String get descEasy => 'Kabeh operator kasedhiya.';

  @override
  String get descIntermediate => 'Kalebu pangkat, oyot, lan faktorial.';

  @override
  String get descAdvanced => 'Set operator sing luwih sithik.';

  @override
  String get descHard => 'Mung operasi dhasar.';

  @override
  String get help => 'Pitulung';

  @override
  String get settings => 'Setelan';

  @override
  String get understood => 'Ngerti';

  @override
  String get difficultyHelpText =>
      'Pilih tingkat kesulitan banjur tutul Wiwiti kanggo miwiti tantangan anyar. Tutul jeneng sampeyan ing sisih ndhuwur kanggo ndeleng profil lan riwayat solusi.';

  @override
  String get backToDifficulties => 'Bali menyang tingkat kesulitan';

  @override
  String get profileAndHistory => 'Profil & Riwayat';

  @override
  String get tapToAdd => 'Tutul kanggo nambah';

  @override
  String get tapToSelect => 'Tutul kanggo milih';

  @override
  String get verifyEquation => 'Priksa persamaan';

  @override
  String get undoLast => 'Batalake item pungkasan';

  @override
  String get skipPuzzle => 'Liwati tantangan';

  @override
  String get howToPlay => 'Cara dolanan';

  @override
  String get gameHelpText =>
      'Angka lan tandha padha karo wis dipasang. Seret operator saka palet menyang papan kosong ing antarane angka kanggo nggawe ekspresi ing saben sisih.\n\nYen wis rampung, tutul Priksa. Operator sing kasedhiya beda-beda miturut tingkat kesulitan. Kanggo nilai mutlak, gunakake | sadurunge lan sawise ekspresi; kanggo floor lan ceiling, gunakake ⌊…⌋ lan ⌈…⌉.';

  @override
  String get latexRepresentation => 'Representasi LaTeX';

  @override
  String get useAllFourNumbers =>
      'Gunakake kabeh papat angka sadurunge mriksa persamaan.';

  @override
  String get fillBothSides => 'Isi loro-lorone sisih persamaan.';

  @override
  String equationMismatch(String left, String right) {
    return 'Persamaan ora cocok: $left ≠ $right.';
  }

  @override
  String get equationCorrect => 'Bener! Sampeyan nemokake persamaan sing sah.';

  @override
  String get outOfRange =>
      'Ekspresi ngasilake nilai ing njaba wates sing diidini.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'Operator “$operator” ora kasedhiya ing tingkat $difficulty.';
  }

  @override
  String get useProvidedNumbersOnly =>
      'Gunakake mung angka sing diwenehake dening tantangan.';

  @override
  String get useEachNumberOnce =>
      'Sampeyan kudu nggunakake saben saka papat angka mau sepisan wae.';

  @override
  String get noExtraNumbers =>
      'Gunakake saben angka sing diwenehake sepisan wae, tanpa nambah angka liyane.';

  @override
  String unrecognizedChar(String char) {
    return 'Karakter ora dikenal: “$char”.';
  }

  @override
  String get enterMathExpression => 'Lebokake ekspresi matematika.';

  @override
  String get negativeSqrt =>
      'Ora bisa ngitung oyot kuadrat real saka angka negatif.';

  @override
  String get invalidFactorial =>
      'Faktorial mung bisa ditrapake kanggo angka wutuh non-negatif.';

  @override
  String get factorialTooLarge => 'Asil faktorial kegedhen kanggo dolanan iki.';

  @override
  String get divisionByZero => 'Pembagian karo nol ora diidini.';

  @override
  String integerDivisionOnly(String difficulty) {
    return 'Ing tingkat $difficulty, saben pembagian kudu ngasilake angka wutuh.';
  }

  @override
  String get notFiniteResult =>
      'Operasi iki ora ngasilake angka real sing winates.';

  @override
  String unexpectedToken(String token) {
    return 'Token ora dikarepake: “$token”.';
  }

  @override
  String get incompleteExpression => 'Ekspresi rampung sadurunge jangkep.';

  @override
  String expectedNumberOrParen(String token) {
    return 'Dikarepake angka utawa “(”, nanging ditemokake “$token”.';
  }

  @override
  String expectedToken(String expected) {
    return 'Dikarepake “$expected”.';
  }

  @override
  String get signOut => 'Metu';

  @override
  String get solvedSolutions => 'Solusi Rampung';

  @override
  String get noSolutionsYet =>
      'Sampeyan durung ngrampungake tantangan apa wae.';

  @override
  String get completePuzzlePrompt =>
      'Rampungake persamaan ing dolanan kanggo nyathet ing kene!';

  @override
  String numbersLabel(String numbers) {
    return 'Angka: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return 'Dirampungake ing $date';
  }

  @override
  String get saveSolutionError =>
      'Ora bisa nyimpen skor menyang cloud. Priksa sambungan internet sampeyan.';

  @override
  String get selectLanguage => 'Pilih Basa';

  @override
  String get whatsNewTitle => 'Anyar ing v0.3';

  @override
  String get whatsNewEquationDiffTitle => 'Kesulitan Persamaan';

  @override
  String get whatsNewEquationDiffDesc =>
      'Pilih kesulitan teka-teki (mode Lanjutan lan Angel ora duwe pilihan iki).';

  @override
  String get whatsNewDragDropTitle => 'Seret utawa Tutul Operator';

  @override
  String get whatsNewDragDropDesc =>
      'Saiki sampeyan bisa nyeret operator langsung menyang persamaan saliyane nutul.';

  @override
  String get whatsNewScrollViewTitle => 'Tampilan Persamaan Bisa Digulung';

  @override
  String get whatsNewScrollViewDesc =>
      'Tampilan persamaan dianyari supaya bisa digulung ngiwa-nengen yen dawa banget.';

  @override
  String get whatsNewDailyTitle => 'Tantangan Saben Dina';

  @override
  String get whatsNewDailyDesc =>
      'Nambahake tantangan saben dina kanthi watesan operator tartamtu.';

  @override
  String get gotIt => 'Ngerti!';

  @override
  String get hintApplied =>
      'Pituduh ditrapake! Teka-teki iki saiki regane separo poin.';

  @override
  String get dailyChallengeCompleted => 'Tantangan saben dina rampung!';

  @override
  String get puzzleLoadError => 'Ora bisa ngemot tantangan.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'Kesulitan persamaan $rank';
  }

  @override
  String get hintTooltip => 'Pituduh (nyuda poin dadi separo)';

  @override
  String get hintLabel => 'Pituduh';

  @override
  String get tapToRemove => 'Tutul kanggo mbusak';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'Kesulitan teka-teki ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'Pilih apa teka-teki ngetutake skor sampeyan utawa netepake level tartamtu.';

  @override
  String get dynamicSelection => 'Pilihan gawan (dinamis)';

  @override
  String get dynamicSelectionDescription =>
      'Nyetel kesulitan teka-teki kanthi otomatis miturut poin sampeyan.';

  @override
  String get manualSelection => 'Pilihan manual';

  @override
  String get manualSelectionDescription =>
      'Pilih kanthi pas level solusi sing pengin dilatih.';

  @override
  String get continueToGame => 'Terusake menyang dolanan';

  @override
  String get rankingTop10 => 'Peringkat 10 ndhuwur';

  @override
  String get viewRanking => 'Deleng peringkat';

  @override
  String get rankingTitle => '10 Ndhuwur • Peringkat';

  @override
  String rankingLoadError(String error) {
    return 'Ora bisa ngemot peringkat: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return 'Durung ana pamain sing entuk skor ing $difficulty.';
  }

  @override
  String get youLabel => 'Sampeyan';

  @override
  String yourPosition(int rank, int score) {
    return 'Posisi sampeyan: #$rank ($score poin)';
  }

  @override
  String get noScoreInDifficulty =>
      'Sampeyan durung entuk skor ing tingkat kesulitan iki.';

  @override
  String get dailyChallenge => 'Tantangan saben dina';

  @override
  String get completed => 'Rampung';

  @override
  String get playDailyChallengeAgain => 'Mainake tantangan saben dina maneh';

  @override
  String get playDailyChallenge => 'Mainake tantangan saben dina';

  @override
  String get tierEasy => 'Gampang (Level 1–6)';

  @override
  String get tierIntermediate => 'Sedhengan (Level 7–11)';

  @override
  String get tierHard => 'Angel (Level 12–15)';

  @override
  String get tierVeryHard => 'Angel banget (Level 16–17)';

  @override
  String get tierExtreme => 'Ekstrem (Tantangan bebas)';

  @override
  String get playerFallback => 'Pamain';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'Watesan tantangan: “$operator” ora diidini (digunakake $actual kaping).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'Watesan tantangan: gunakake pas $expected “$operator” (sampeyan nggunakake $actual).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'Operator uner ora dikenal: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'Operator biner ora dikenal: $operator.';
  }
}
