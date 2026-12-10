// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'Versi beta';

  @override
  String get groupMembersTitle => 'Anggota kelompok:';

  @override
  String get copyrightNotice =>
      'Proyek berdasarkan program Emplake. Hak cipta dilindungi undang-undang oleh Walter Alexandre Carnielli.';

  @override
  String get languageLabel => 'Bahasa';

  @override
  String get playerName => 'Pemain';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get close => 'Tutup';

  @override
  String get appearance => 'Tampilan';

  @override
  String get systemTheme => 'Default perangkat';

  @override
  String get lightTheme => 'Terang';

  @override
  String get darkTheme => 'Gelap';

  @override
  String get textSection => 'Teks';

  @override
  String get textFont => 'Font teks';

  @override
  String get fontSystem => 'Default sistem';

  @override
  String get fontSansSerif => 'Sans serif';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMonospace => 'Monospace';

  @override
  String get textSize => 'Ukuran teks';

  @override
  String get textExample => 'Contoh teks';

  @override
  String get appColor => 'Warna aplikasi';

  @override
  String get seedColorHint =>
      'Pilih warna utama untuk menghasilkan palet tema.';

  @override
  String get preview => 'Pratinjau';

  @override
  String get changesImmediate => 'Perubahan langsung diterapkan.';

  @override
  String get justNow => 'Baru saja';

  @override
  String historyLoadError(String error) {
    return 'Tidak dapat memuat riwayat: $error';
  }

  @override
  String get profileHelpText =>
      'Di sini Anda dapat melihat semua persamaan yang telah Anda selesaikan di akun Anda.';

  @override
  String get leftSide => 'kiri';

  @override
  String get rightSide => 'kanan';

  @override
  String selectEquationSide(String side) {
    return 'Pilih sisi $side persamaan';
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
      'Ketuk di sini untuk melihat riwayat solusi Anda.';

  @override
  String get yourScores => 'Skor Anda';

  @override
  String get points => 'poin';

  @override
  String get chooseDifficulty => 'Pilih tingkat kesulitan';

  @override
  String startWithDifficulty(String difficulty) {
    return 'Mulai • $difficulty';
  }

  @override
  String get diffEasy => 'Mudah';

  @override
  String get diffIntermediate => 'Menengah';

  @override
  String get diffAdvanced => 'Lanjutan';

  @override
  String get diffHard => 'Sulit';

  @override
  String get descEasy => 'Semua operator tersedia.';

  @override
  String get descIntermediate => 'Mencakup pangkat, akar, dan faktorial.';

  @override
  String get descAdvanced => 'Kumpulan operator yang lebih sedikit.';

  @override
  String get descHard => 'Hanya operasi dasar.';

  @override
  String get help => 'Bantuan';

  @override
  String get settings => 'Pengaturan';

  @override
  String get understood => 'Mengerti';

  @override
  String get difficultyHelpText =>
      'Pilih tingkat kesulitan dan ketuk Mulai untuk memulai tantangan baru. Ketuk nama Anda di bagian atas untuk melihat profil dan riwayat solusi.';

  @override
  String get backToDifficulties => 'Kembali ke tingkat kesulitan';

  @override
  String get profileAndHistory => 'Profil & Riwayat';

  @override
  String get tapToAdd => 'Ketuk untuk menambah';

  @override
  String get tapToSelect => 'Ketuk untuk memilih';

  @override
  String get verifyEquation => 'Verifikasi persamaan';

  @override
  String get undoLast => 'Batalkan item terakhir';

  @override
  String get skipPuzzle => 'Lewati tantangan';

  @override
  String get howToPlay => 'Cara bermain';

  @override
  String get gameHelpText =>
      'Angka dan tanda sama dengan sudah ditempatkan. Seret operator dari palet ke celah di antara angka untuk menyusun ekspresi di setiap sisi.\n\nSetelah selesai, ketuk Verifikasi. Operator yang tersedia berbeda menurut tingkat kesulitan. Untuk nilai mutlak, gunakan | sebelum dan sesudah ekspresi; untuk floor dan ceiling, gunakan ⌊…⌋ dan ⌈…⌉.';

  @override
  String get latexRepresentation => 'Representasi LaTeX';

  @override
  String get useAllFourNumbers =>
      'Gunakan keempat angka sebelum memverifikasi persamaan.';

  @override
  String get fillBothSides => 'Isi kedua sisi persamaan.';

  @override
  String equationMismatch(String left, String right) {
    return 'Persamaan tidak sesuai: $left ≠ $right.';
  }

  @override
  String get equationCorrect => 'Benar! Anda menemukan persamaan yang valid.';

  @override
  String get outOfRange =>
      'Ekspresi menghasilkan nilai di luar batas yang diizinkan.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'Operator “$operator” tidak tersedia pada tingkat $difficulty.';
  }

  @override
  String get useProvidedNumbersOnly =>
      'Gunakan hanya angka yang disediakan oleh tantangan.';

  @override
  String get useEachNumberOnce =>
      'Anda harus menggunakan masing-masing dari keempat angka tepat satu kali.';

  @override
  String get noExtraNumbers =>
      'Gunakan setiap angka yang diberikan tepat satu kali, tanpa menambahkan angka lain.';

  @override
  String unrecognizedChar(String char) {
    return 'Karakter tidak dikenal: “$char”.';
  }

  @override
  String get enterMathExpression => 'Masukkan ekspresi matematika.';

  @override
  String get negativeSqrt =>
      'Tidak dapat menghitung akar kuadrat real dari bilangan negatif.';

  @override
  String get invalidFactorial =>
      'Faktorial hanya dapat diterapkan pada bilangan bulat non-negatif.';

  @override
  String get factorialTooLarge =>
      'Hasil faktorial terlalu besar untuk permainan ini.';

  @override
  String get divisionByZero => 'Pembagian dengan nol tidak diperbolehkan.';

  @override
  String integerDivisionOnly(String difficulty) {
    return 'Pada tingkat $difficulty, setiap pembagian harus menghasilkan bilangan bulat.';
  }

  @override
  String get notFiniteResult =>
      'Operasi ini tidak menghasilkan bilangan real yang berhingga.';

  @override
  String unexpectedToken(String token) {
    return 'Token tidak terduga: “$token”.';
  }

  @override
  String get incompleteExpression => 'Ekspresi berakhir sebelum selesai.';

  @override
  String expectedNumberOrParen(String token) {
    return 'Diharapkan angka atau “(”, tetapi ditemukan “$token”.';
  }

  @override
  String expectedToken(String expected) {
    return 'Diharapkan “$expected”.';
  }

  @override
  String get signOut => 'Keluar';

  @override
  String get solvedSolutions => 'Solusi Terselesaikan';

  @override
  String get noSolutionsYet => 'Anda belum menyelesaikan tantangan apa pun.';

  @override
  String get completePuzzlePrompt =>
      'Selesaikan persamaan di dalam permainan untuk mencatatnya di sini!';

  @override
  String numbersLabel(String numbers) {
    return 'Angka: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return 'Diselesaikan pada $date';
  }

  @override
  String get saveSolutionError =>
      'Tidak dapat menyimpan skor Anda ke cloud. Periksa koneksi Anda.';

  @override
  String get selectLanguage => 'Pilih Bahasa';

  @override
  String get whatsNewTitle => 'Yang Baru di v0.3';

  @override
  String get whatsNewEquationDiffTitle => 'Kesulitan Persamaan';

  @override
  String get whatsNewEquationDiffDesc =>
      'Pilih tingkat kesulitan teka-teki (mode Lanjutan dan Sulit tidak memiliki opsi ini).';

  @override
  String get whatsNewDragDropTitle => 'Seret atau Ketuk Operator';

  @override
  String get whatsNewDragDropDesc =>
      'Sekarang Anda dapat menyeret operator langsung ke dalam persamaan selain mengetuknya.';

  @override
  String get whatsNewScrollViewTitle => 'Tampilan Persamaan Dapat Digulir';

  @override
  String get whatsNewScrollViewDesc =>
      'Tampilan persamaan diperbarui sehingga dapat digulir secara horizontal jika terlalu lebar.';

  @override
  String get whatsNewDailyTitle => 'Tantangan Harian';

  @override
  String get whatsNewDailyDesc =>
      'Menambahkan tantangan harian dengan batasan operator tertentu.';

  @override
  String get gotIt => 'Mengerti!';

  @override
  String get hintApplied =>
      'Petunjuk diterapkan! Teka-teki ini sekarang bernilai setengah poin.';

  @override
  String get dailyChallengeCompleted => 'Tantangan harian selesai!';

  @override
  String get puzzleLoadError => 'Tidak dapat memuat tantangan.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'Kesulitan persamaan $rank';
  }

  @override
  String get hintTooltip => 'Petunjuk (membagi dua poin)';

  @override
  String get hintLabel => 'Petunjuk';

  @override
  String get tapToRemove => 'Ketuk untuk menghapus';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'Kesulitan teka-teki ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'Pilih apakah teka-teki menyesuaikan skor Anda atau menetapkan level tertentu.';

  @override
  String get dynamicSelection => 'Pilihan default (dinamis)';

  @override
  String get dynamicSelectionDescription =>
      'Menyesuaikan kesulitan teka-teki secara otomatis berdasarkan poin Anda.';

  @override
  String get manualSelection => 'Pilihan manual';

  @override
  String get manualSelectionDescription =>
      'Pilih dengan tepat level solusi yang ingin Anda latih.';

  @override
  String get continueToGame => 'Lanjutkan ke permainan';

  @override
  String get rankingTop10 => 'Peringkat 10 teratas';

  @override
  String get viewRanking => 'Lihat peringkat';

  @override
  String get rankingTitle => '10 Teratas • Peringkat';

  @override
  String rankingLoadError(String error) {
    return 'Tidak dapat memuat peringkat: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return 'Belum ada pemain yang mencetak skor di $difficulty.';
  }

  @override
  String get youLabel => 'Anda';

  @override
  String yourPosition(int rank, int score) {
    return 'Posisi Anda: #$rank ($score poin)';
  }

  @override
  String get noScoreInDifficulty =>
      'Anda belum mencetak skor di tingkat kesulitan ini.';

  @override
  String get dailyChallenge => 'Tantangan harian';

  @override
  String get completed => 'Selesai';

  @override
  String get playDailyChallengeAgain => 'Mainkan tantangan harian lagi';

  @override
  String get playDailyChallenge => 'Mainkan tantangan harian';

  @override
  String get tierEasy => 'Mudah (Level 1–6)';

  @override
  String get tierIntermediate => 'Menengah (Level 7–11)';

  @override
  String get tierHard => 'Sulit (Level 12–15)';

  @override
  String get tierVeryHard => 'Sangat sulit (Level 16–17)';

  @override
  String get tierExtreme => 'Ekstrem (Tantangan bebas)';

  @override
  String get playerFallback => 'Pemain';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'Batasan tantangan: “$operator” tidak diizinkan (digunakan $actual kali).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'Batasan tantangan: gunakan tepat $expected “$operator” (Anda menggunakan $actual).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'Operator uner tidak dikenal: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'Operator biner tidak dikenal: $operator.';
  }
}
