/// Validator utilities for form inputs
class Validators {
  /// Validates that a field is not empty
  static String? required(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? "Trường này"} không được để trống';
    }
    return null;
  }

  /// Validates amount field (must be positive number)
  static String? amount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Số tiền không được để trống';
    }

    final amount = double.tryParse(value.replaceAll(',', ''));
    if (amount == null) {
      return 'Số tiền không hợp lệ';
    }

    if (amount <= 0) {
      return 'Số tiền phải lớn hơn 0';
    }

    if (amount > 999999999999) {
      return 'Số tiền quá lớn';
    }

    return null;
  }

  /// Validates category (from predefined list)
  static String? category(String? value, List<String> validCategories) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng chọn danh mục';
    }

    if (!validCategories.contains(value)) {
      return 'Danh mục không hợp lệ';
    }

    return null;
  }

  /// Validates date (not in future for transactions)
  static String? date(DateTime? value, {bool allowFuture = false}) {
    if (value == null) {
      return 'Vui lòng chọn ngày';
    }

    if (!allowFuture && value.isAfter(DateTime.now())) {
      return 'Ngày không thể ở tương lai';
    }

    return null;
  }

  /// Validates group name
  static String? groupName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Tên nhóm không được để trống';
    }

    if (value.trim().length < 3) {
      return 'Tên nhóm phải có ít nhất 3 ký tự';
    }

    if (value.trim().length > 50) {
      return 'Tên nhóm không được vượt quá 50 ký tự';
    }

    return null;
  }

  /// Validates member count
  static String? memberCount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Số lượng thành viên không được để trống';
    }

    final count = int.tryParse(value);
    if (count == null) {
      return 'Số lượng không hợp lệ';
    }

    if (count < 2) {
      return 'Nhóm phải có ít nhất 2 thành viên';
    }

    if (count > 100) {
      return 'Số lượng thành viên tối đa là 100';
    }

    return null;
  }

  /// Validates note/description (optional but with max length)
  static String? note(String? value, {int maxLength = 200}) {
    if (value == null || value.trim().isEmpty) {
      return null; // Note is optional
    }

    if (value.trim().length > maxLength) {
      return 'Ghi chú không được vượt quá $maxLength ký tự';
    }

    return null;
  }

  /// Validates email format
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email không được để trống';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Email không hợp lệ';
    }

    return null;
  }

  /// Validates phone number (Vietnamese format)
  static String? phoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Số điện thoại không được để trống';
    }

    final phoneRegex = RegExp(r'^(0|\+84)[0-9]{9}$');
    final cleanValue = value.replaceAll(RegExp(r'[\s-]'), '');

    if (!phoneRegex.hasMatch(cleanValue)) {
      return 'Số điện thoại không hợp lệ';
    }

    return null;
  }

  /// Combines multiple validators
  static String? Function(String?) combine(
    List<String? Function(String?)> validators,
  ) {
    return (String? value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) {
          return error;
        }
      }
      return null;
    };
  }
}
