// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'Beta sürümü';

  @override
  String get groupMembersTitle => 'Grup üyeleri:';

  @override
  String get copyrightNotice =>
      'Emplake programını temel alan proje. Tüm hakları Walter Alexandre Carnielli\'ye aittir.';

  @override
  String get languageLabel => 'Dil';

  @override
  String get playerName => 'Oyuncu';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get close => 'Kapat';

  @override
  String get appearance => 'Görünüm';

  @override
  String get systemTheme => 'Cihaz varsayılanı';

  @override
  String get lightTheme => 'Açık';

  @override
  String get darkTheme => 'Koyu';

  @override
  String get textSection => 'Metin';

  @override
  String get textFont => 'Metin yazı tipi';

  @override
  String get fontSystem => 'Sistem varsayılanı';

  @override
  String get fontSansSerif => 'Sans serif';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMonospace => 'Eşit aralıklı';

  @override
  String get textSize => 'Metin boyutu';

  @override
  String get textExample => 'Örnek metin';

  @override
  String get appColor => 'Uygulama rengi';

  @override
  String get seedColorHint =>
      'Tema paletini oluşturmak için bir ana renk seçin.';

  @override
  String get preview => 'Önizleme';

  @override
  String get changesImmediate => 'Değişiklikler hemen uygulanır.';

  @override
  String get justNow => 'Az önce';

  @override
  String historyLoadError(String error) {
    return 'Geçmiş yüklenemedi: $error';
  }

  @override
  String get profileHelpText =>
      'Burada hesabınızda çözdüğünüz tüm denklemleri görebilirsiniz.';

  @override
  String get leftSide => 'sol';

  @override
  String get rightSide => 'sağ';

  @override
  String selectEquationSide(String side) {
    return 'Denklemin $side tarafını seçin';
  }

  @override
  String addOperator(String operator) {
    return '$operator ekle';
  }

  @override
  String get powerOperator => 'üs';

  @override
  String get moduloOperator => 'mutlak değer';

  @override
  String get floorOperator => 'taban';

  @override
  String get ceilingOperator => 'tavan';

  @override
  String helloPlayer(String name) {
    return 'Merhaba, $name!';
  }

  @override
  String get tapToViewHistory =>
      'Çözüm geçmişinizi görmek için buraya dokunun.';

  @override
  String get yourScores => 'Puanlarınız';

  @override
  String get points => 'puan';

  @override
  String get chooseDifficulty => 'Bir zorluk seçin';

  @override
  String startWithDifficulty(String difficulty) {
    return 'Başla • $difficulty';
  }

  @override
  String get diffEasy => 'Kolay';

  @override
  String get diffIntermediate => 'Orta';

  @override
  String get diffAdvanced => 'İleri';

  @override
  String get diffHard => 'Zor';

  @override
  String get descEasy => 'Tüm operatörler kullanılabilir.';

  @override
  String get descIntermediate => 'Üs, karekök ve faktöriyel içerir.';

  @override
  String get descAdvanced => 'Daha küçük bir operatör kümesi.';

  @override
  String get descHard => 'Yalnızca temel işlemler.';

  @override
  String get help => 'Yardım';

  @override
  String get settings => 'Ayarlar';

  @override
  String get understood => 'Anladım';

  @override
  String get difficultyHelpText =>
      'Bir zorluk seçin ve yeni bir mücadeleye başlamak için Başla\'ya dokunun. Profilinizi ve çözüm geçmişinizi görmek için üstteki adınıza dokunun.';

  @override
  String get backToDifficulties => 'Zorluklara geri dön';

  @override
  String get profileAndHistory => 'Profil ve Geçmiş';

  @override
  String get tapToAdd => 'Eklemek için dokunun';

  @override
  String get tapToSelect => 'Seçmek için dokunun';

  @override
  String get verifyEquation => 'Denklemi doğrula';

  @override
  String get undoLast => 'Son öğeyi geri al';

  @override
  String get skipPuzzle => 'Mücadeleyi atla';

  @override
  String get howToPlay => 'Nasıl oynanır';

  @override
  String get gameHelpText =>
      'Sayılar ve eşittir işareti zaten yerleştirilmiştir. Her iki tarafta bir ifade oluşturmak için paletten operatörleri sayıların arasındaki boşluklara sürükleyin.\n\nBitirdiğinizde Doğrula\'ya dokunun. Kullanılabilir operatörler zorluğa göre değişir. Mutlak değer için ifadenin başına ve sonuna | koyun; taban ve tavan için ⌊…⌋ ve ⌈…⌉ kullanın.';

  @override
  String get latexRepresentation => 'LaTeX gösterimi';

  @override
  String get useAllFourNumbers =>
      'Denklemi doğrulamadan önce dört sayının tamamını kullanın.';

  @override
  String get fillBothSides => 'Denklemin her iki tarafını da doldurun.';

  @override
  String equationMismatch(String left, String right) {
    return 'Eşitlik sağlanmıyor: $left ≠ $right.';
  }

  @override
  String get equationCorrect => 'Doğru! Geçerli bir eşitlik buldunuz.';

  @override
  String get outOfRange =>
      'İfade izin verilen aralığın dışında bir değer üretiyor.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return '“$operator” operatörü $difficulty seviyesinde kullanılamaz.';
  }

  @override
  String get useProvidedNumbersOnly =>
      'Yalnızca mücadelede verilen sayıları kullanın.';

  @override
  String get useEachNumberOnce =>
      'Dört sayının her birini tam olarak bir kez kullanmalısınız.';

  @override
  String get noExtraNumbers =>
      'Başka sayı eklemeden verilen her sayıyı tam olarak bir kez kullanın.';

  @override
  String unrecognizedChar(String char) {
    return 'Tanınmayan karakter: “$char”.';
  }

  @override
  String get enterMathExpression => 'Bir matematiksel ifade girin.';

  @override
  String get negativeSqrt => 'Negatif bir sayının reel karekökü hesaplanamaz.';

  @override
  String get invalidFactorial =>
      'Faktöriyel yalnızca negatif olmayan tam sayılara uygulanabilir.';

  @override
  String get factorialTooLarge => 'Faktöriyel sonucu bu oyun için çok büyük.';

  @override
  String get divisionByZero => 'Sıfıra bölme işlemine izin verilmez.';

  @override
  String integerDivisionOnly(String difficulty) {
    return '$difficulty seviyesinde her bölme işleminin sonucu bir tam sayı olmalıdır.';
  }

  @override
  String get notFiniteResult => 'İşlem sonlu bir reel sayı üretmiyor.';

  @override
  String unexpectedToken(String token) {
    return 'Beklenmeyen simge: “$token”.';
  }

  @override
  String get incompleteExpression => 'İfade tamamlanmadan sona erdi.';

  @override
  String expectedNumberOrParen(String token) {
    return 'Bir sayı veya “(” bekleniyordu, ancak “$token” bulundu.';
  }

  @override
  String expectedToken(String expected) {
    return '“$expected” bekleniyordu.';
  }

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get solvedSolutions => 'Çözülenler';

  @override
  String get noSolutionsYet => 'Henüz hiçbir mücadeleyi çözmediniz.';

  @override
  String get completePuzzlePrompt =>
      'Buraya kaydetmek için oyunda bir denklemi tamamlayın!';

  @override
  String numbersLabel(String numbers) {
    return 'Sayılar: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return '$date tarihinde çözüldü';
  }

  @override
  String get saveSolutionError =>
      'Puanınız buluta kaydedilemedi. Bağlantınızı kontrol edin.';

  @override
  String get selectLanguage => 'Dil Seçin';

  @override
  String get whatsNewTitle => 'v0.3 Yenilikleri';

  @override
  String get whatsNewEquationDiffTitle => 'Denklem Zorluğu';

  @override
  String get whatsNewEquationDiffDesc =>
      'Bulmaca zorluğunu seçin (İleri ve Zor modlarında bu seçenek yoktur).';

  @override
  String get whatsNewDragDropTitle => 'Operatörleri Sürükleyin veya Dokunun';

  @override
  String get whatsNewDragDropDesc =>
      'Artık dokunmanın yanı sıra operatörleri doğrudan denkleme sürükleyebilirsiniz.';

  @override
  String get whatsNewScrollViewTitle => 'Kaydırılabilir Denklem Görünümü';

  @override
  String get whatsNewScrollViewDesc =>
      'Çok genişlediğinde yatay olarak kaydırılabilen güncellenmiş denklem görünümü.';

  @override
  String get whatsNewDailyTitle => 'Günlük Meydan Okuma';

  @override
  String get whatsNewDailyDesc =>
      'Belirli operatör kısıtlamalarına sahip günlük meydan okuma eklendi.';

  @override
  String get gotIt => 'Anladım!';

  @override
  String get hintApplied =>
      'İpucu uygulandı! Bu bulmaca artık yarı puan değerinde olacak.';

  @override
  String get dailyChallengeCompleted => 'Günlük meydan okuma tamamlandı!';

  @override
  String get puzzleLoadError => 'Mücadele yüklenemedi.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'Denklem zorluğu $rank';
  }

  @override
  String get hintTooltip => 'İpucu (puanı yarıya indirir)';

  @override
  String get hintLabel => 'İpucu';

  @override
  String get tapToRemove => 'Kaldırmak için dokunun';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'Bulmaca zorluğu ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'Bulmacaların puanınıza göre mi ölçekleneceğini yoksa belirli bir seviyede mi sabitleneceğini seçin.';

  @override
  String get dynamicSelection => 'Varsayılan seçim (dinamik)';

  @override
  String get dynamicSelectionDescription =>
      'Puanınıza göre bulmaca zorluğunu otomatik olarak ayarlar.';

  @override
  String get manualSelection => 'Manuel seçim';

  @override
  String get manualSelectionDescription =>
      'Pratik yapmak istediğiniz çözüm seviyesini tam olarak seçin.';

  @override
  String get continueToGame => 'Oyuna devam et';

  @override
  String get rankingTop10 => 'İlk 10 sıralaması';

  @override
  String get viewRanking => 'Sıralamayı gör';

  @override
  String get rankingTitle => 'İlk 10 • Sıralama';

  @override
  String rankingLoadError(String error) {
    return 'Sıralama yüklenemedi: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return '$difficulty seviyesinde henüz hiçbir oyuncu puan almadı.';
  }

  @override
  String get youLabel => 'Siz';

  @override
  String yourPosition(int rank, int score) {
    return 'Sıranız: #$rank ($score puan)';
  }

  @override
  String get noScoreInDifficulty => 'Bu zorluk seviyesinde henüz puanınız yok.';

  @override
  String get dailyChallenge => 'Günlük meydan okuma';

  @override
  String get completed => 'Tamamlandı';

  @override
  String get playDailyChallengeAgain => 'Günlük meydan okumayı tekrar oyna';

  @override
  String get playDailyChallenge => 'Günlük meydan okumayı oyna';

  @override
  String get tierEasy => 'Kolay (Seviye 1–6)';

  @override
  String get tierIntermediate => 'Orta (Seviye 7–11)';

  @override
  String get tierHard => 'Zor (Seviye 12–15)';

  @override
  String get tierVeryHard => 'Çok zor (Seviye 16–17)';

  @override
  String get tierExtreme => 'Ekstrem (Serbest meydan okuma)';

  @override
  String get playerFallback => 'Oyuncu';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'Meydan okuma kısıtlaması: “$operator” kullanılamaz ($actual kez kullanıldı).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'Meydan okuma kısıtlaması: tam olarak $expected kez “$operator” kullanın ($actual kez kullandınız).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'Bilinmeyen tekli operatör: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'Bilinmeyen ikili operatör: $operator.';
  }
}
