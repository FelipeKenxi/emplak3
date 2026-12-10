// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Emplak3';

  @override
  String get betaVersion => 'Phiên bản beta';

  @override
  String get groupMembersTitle => 'Thành viên nhóm:';

  @override
  String get copyrightNotice =>
      'Dự án dựa trên chương trình Emplake. Mọi quyền được bảo lưu cho Walter Alexandre Carnielli.';

  @override
  String get languageLabel => 'Ngôn ngữ';

  @override
  String get playerName => 'Người chơi';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get close => 'Đóng';

  @override
  String get appearance => 'Giao diện';

  @override
  String get systemTheme => 'Mặc định thiết bị';

  @override
  String get lightTheme => 'Sáng';

  @override
  String get darkTheme => 'Tối';

  @override
  String get textSection => 'Văn bản';

  @override
  String get textFont => 'Phông chữ';

  @override
  String get fontSystem => 'Mặc định hệ thống';

  @override
  String get fontSansSerif => 'Sans serif';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMonospace => 'Monospace';

  @override
  String get textSize => 'Cỡ chữ';

  @override
  String get textExample => 'Văn bản mẫu';

  @override
  String get appColor => 'Màu ứng dụng';

  @override
  String get seedColorHint => 'Chọn một màu chủ đạo để tạo bảng màu giao diện.';

  @override
  String get preview => 'Xem trước';

  @override
  String get changesImmediate => 'Các thay đổi được áp dụng ngay lập tức.';

  @override
  String get justNow => 'Vừa xong';

  @override
  String historyLoadError(String error) {
    return 'Không thể tải lịch sử: $error';
  }

  @override
  String get profileHelpText =>
      'Tại đây bạn có thể xem tất cả các phương trình đã giải trong tài khoản của mình.';

  @override
  String get leftSide => 'trái';

  @override
  String get rightSide => 'phải';

  @override
  String selectEquationSide(String side) {
    return 'Chọn vế $side của phương trình';
  }

  @override
  String addOperator(String operator) {
    return 'Thêm $operator';
  }

  @override
  String get powerOperator => 'lũy thừa';

  @override
  String get moduloOperator => 'giá trị tuyệt đối';

  @override
  String get floorOperator => 'làm tròn xuống';

  @override
  String get ceilingOperator => 'làm tròn lên';

  @override
  String helloPlayer(String name) {
    return 'Xin chào, $name!';
  }

  @override
  String get tapToViewHistory =>
      'Chạm vào đây để xem lịch sử lời giải của bạn.';

  @override
  String get yourScores => 'Điểm của bạn';

  @override
  String get points => 'điểm';

  @override
  String get chooseDifficulty => 'Chọn độ khó';

  @override
  String startWithDifficulty(String difficulty) {
    return 'Bắt đầu • $difficulty';
  }

  @override
  String get diffEasy => 'Dễ';

  @override
  String get diffIntermediate => 'Trung bình';

  @override
  String get diffAdvanced => 'Nâng cao';

  @override
  String get diffHard => 'Khó';

  @override
  String get descEasy => 'Có sẵn tất cả các toán tử.';

  @override
  String get descIntermediate => 'Bao gồm lũy thừa, căn bậc hai và giai thừa.';

  @override
  String get descAdvanced => 'Tập hợp toán tử ít hơn.';

  @override
  String get descHard => 'Chỉ có các phép tính cơ bản.';

  @override
  String get help => 'Trợ giúp';

  @override
  String get settings => 'Cài đặt';

  @override
  String get understood => 'Đã hiểu';

  @override
  String get difficultyHelpText =>
      'Chọn một độ khó và chạm Bắt đầu để bắt đầu thử thách mới. Chạm vào tên của bạn ở trên cùng để xem hồ sơ và lịch sử lời giải.';

  @override
  String get backToDifficulties => 'Quay lại độ khó';

  @override
  String get profileAndHistory => 'Hồ sơ & Lịch sử';

  @override
  String get tapToAdd => 'Chạm để thêm';

  @override
  String get tapToSelect => 'Chạm để chọn';

  @override
  String get verifyEquation => 'Kiểm tra phương trình';

  @override
  String get undoLast => 'Hoàn tác mục cuối';

  @override
  String get skipPuzzle => 'Bỏ qua thử thách';

  @override
  String get howToPlay => 'Cách chơi';

  @override
  String get gameHelpText =>
      'Các con số và dấu bằng đã được đặt sẵn. Kéo các toán tử từ bảng chọn vào khoảng trống giữa các số để tạo biểu thức ở mỗi vế.\n\nKhi hoàn tất, chạm Kiểm tra. Các toán tử khả dụng tùy thuộc vào độ khó. Đối với giá trị tuyệt đối, dùng | trước và sau biểu thức; đối với làm tròn xuống và lên, dùng ⌊…⌋ và ⌈…⌉.';

  @override
  String get latexRepresentation => 'Biểu diễn LaTeX';

  @override
  String get useAllFourNumbers =>
      'Sử dụng cả bốn chữ số trước khi kiểm tra phương trình.';

  @override
  String get fillBothSides => 'Điền đầy đủ cả hai vế của phương trình.';

  @override
  String equationMismatch(String left, String right) {
    return 'Đẳng thức không đúng: $left ≠ $right.';
  }

  @override
  String get equationCorrect =>
      'Chính xác! Bạn đã tìm thấy một đẳng thức hợp lệ.';

  @override
  String get outOfRange =>
      'Biểu thức tạo ra giá trị nằm ngoài phạm vi cho phép.';

  @override
  String operatorNotAllowed(String operator, String difficulty) {
    return 'Toán tử “$operator” không khả dụng ở cấp độ $difficulty.';
  }

  @override
  String get useProvidedNumbersOnly =>
      'Chỉ sử dụng các số được cung cấp trong thử thách.';

  @override
  String get useEachNumberOnce =>
      'Bạn phải sử dụng mỗi số trong bốn số đúng một lần.';

  @override
  String get noExtraNumbers =>
      'Sử dụng mỗi số được cung cấp đúng một lần, không thêm các số khác.';

  @override
  String unrecognizedChar(String char) {
    return 'Ký tự không nhận dạng được: “$char”.';
  }

  @override
  String get enterMathExpression => 'Nhập một biểu thức toán học.';

  @override
  String get negativeSqrt => 'Không thể tính căn bậc hai thực của một số âm.';

  @override
  String get invalidFactorial =>
      'Giai thừa chỉ áp dụng cho số nguyên không âm.';

  @override
  String get factorialTooLarge => 'Kết quả giai thừa quá lớn cho trò chơi này.';

  @override
  String get divisionByZero => 'Không được phép chia cho số không.';

  @override
  String integerDivisionOnly(String difficulty) {
    return 'Ở cấp độ $difficulty, mọi phép chia đều phải cho kết quả là số nguyên.';
  }

  @override
  String get notFiniteResult => 'Phép tính không tạo ra một số thực hữu hạn.';

  @override
  String unexpectedToken(String token) {
    return 'Ký hiệu không mong muốn: “$token”.';
  }

  @override
  String get incompleteExpression => 'Biểu thức kết thúc trước khi hoàn chỉnh.';

  @override
  String expectedNumberOrParen(String token) {
    return 'Cần một số hoặc “(”, nhưng lại thấy “$token”.';
  }

  @override
  String expectedToken(String expected) {
    return 'Cần “$expected”.';
  }

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get solvedSolutions => 'Lời giải đã hoàn thành';

  @override
  String get noSolutionsYet => 'Bạn chưa giải được thử thách nào.';

  @override
  String get completePuzzlePrompt =>
      'Hoàn thành một phương trình trong trò chơi để ghi lại tại đây!';

  @override
  String numbersLabel(String numbers) {
    return 'Các số: $numbers';
  }

  @override
  String solvedAtLabel(String date) {
    return 'Đã giải vào $date';
  }

  @override
  String get saveSolutionError =>
      'Không thể lưu điểm của bạn lên đám mây. Hãy kiểm tra kết nối.';

  @override
  String get selectLanguage => 'Chọn ngôn ngữ';

  @override
  String get whatsNewTitle => 'Có gì mới ở v0.3';

  @override
  String get whatsNewEquationDiffTitle => 'Độ khó phương trình';

  @override
  String get whatsNewEquationDiffDesc =>
      'Chọn độ khó của câu đố (chế độ Nâng cao và Khó không có tùy chọn này).';

  @override
  String get whatsNewDragDropTitle => 'Kéo hoặc chạm vào toán tử';

  @override
  String get whatsNewDragDropDesc =>
      'Giờ đây bạn có thể kéo trực tiếp toán tử vào phương trình ngoài việc chạm.';

  @override
  String get whatsNewScrollViewTitle => 'Chế độ xem phương trình có thể cuộn';

  @override
  String get whatsNewScrollViewDesc =>
      'Cập nhật hiển thị phương trình có thể cuộn ngang nếu biểu thức quá dài.';

  @override
  String get whatsNewDailyTitle => 'Thử thách hằng ngày';

  @override
  String get whatsNewDailyDesc =>
      'Đã thêm thử thách hằng ngày với các giới hạn toán tử cụ thể.';

  @override
  String get gotIt => 'Đã hiểu!';

  @override
  String get hintApplied =>
      'Đã áp dụng gợi ý! Câu đố này giờ sẽ chỉ tính nửa số điểm.';

  @override
  String get dailyChallengeCompleted => 'Đã hoàn thành thử thách hằng ngày!';

  @override
  String get puzzleLoadError => 'Không thể tải thử thách.';

  @override
  String equationDifficultyAnnouncement(int rank) {
    return 'Độ khó phương trình $rank';
  }

  @override
  String get hintTooltip => 'Gợi ý (giảm một nửa số điểm)';

  @override
  String get hintLabel => 'Gợi ý';

  @override
  String get tapToRemove => 'Chạm để xóa';

  @override
  String plateDifficultyTitle(String difficulty) {
    return 'Độ khó câu đố ($difficulty)';
  }

  @override
  String get plateDifficultyDescription =>
      'Chọn xem câu đố tự điều chỉnh theo điểm của bạn hay cố định một cấp độ cụ thể.';

  @override
  String get dynamicSelection => 'Lựa chọn mặc định (linh hoạt)';

  @override
  String get dynamicSelectionDescription =>
      'Tự động điều chỉnh độ khó câu đố theo số điểm của bạn.';

  @override
  String get manualSelection => 'Lựa chọn thủ công';

  @override
  String get manualSelectionDescription =>
      'Chọn chính xác cấp độ lời giải bạn muốn luyện tập.';

  @override
  String get continueToGame => 'Tiếp tục vào trò chơi';

  @override
  String get rankingTop10 => 'Bảng xếp hạng Top 10';

  @override
  String get viewRanking => 'Xem bảng xếp hạng';

  @override
  String get rankingTitle => 'Top 10 • Bảng xếp hạng';

  @override
  String rankingLoadError(String error) {
    return 'Không thể tải bảng xếp hạng: $error';
  }

  @override
  String rankingNoScores(String difficulty) {
    return 'Chưa có người chơi nào ghi điểm ở mức $difficulty.';
  }

  @override
  String get youLabel => 'Bạn';

  @override
  String yourPosition(int rank, int score) {
    return 'Vị trí của bạn: #$rank ($score điểm)';
  }

  @override
  String get noScoreInDifficulty => 'Bạn chưa ghi điểm ở độ khó này.';

  @override
  String get dailyChallenge => 'Thử thách hằng ngày';

  @override
  String get completed => 'Đã hoàn thành';

  @override
  String get playDailyChallengeAgain => 'Chơi lại thử thách hằng ngày';

  @override
  String get playDailyChallenge => 'Chơi thử thách hằng ngày';

  @override
  String get tierEasy => 'Dễ (Cấp 1–6)';

  @override
  String get tierIntermediate => 'Trung bình (Cấp 7–11)';

  @override
  String get tierHard => 'Khó (Cấp 12–15)';

  @override
  String get tierVeryHard => 'Rất khó (Cấp 16–17)';

  @override
  String get tierExtreme => 'Cực khó (Thử thách tự do)';

  @override
  String get playerFallback => 'Người chơi';

  @override
  String restrictionOperatorForbidden(String operator, int actual) {
    return 'Giới hạn thử thách: không được dùng “$operator” (đã dùng $actual lần).';
  }

  @override
  String restrictionOperatorExact(int expected, String operator, int actual) {
    return 'Giới hạn thử thách: dùng đúng $expected “$operator” (bạn đã dùng $actual).';
  }

  @override
  String unknownUnaryOperator(String operator) {
    return 'Toán tử một ngôi không xác định: $operator.';
  }

  @override
  String unknownBinaryOperator(String operator) {
    return 'Toán tử hai ngôi không xác định: $operator.';
  }
}
