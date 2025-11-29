enum RegexType {
  defaultValidation,
  alphabet,
  phoneNumber,
  email,
  date,
  dateYmd,
  alphaNumeric,
  numeric,
  password,
}

class AppRegex {
  String? defaultValidation(String title, String value) {
    if (value.isEmpty) {
      return "Harap isi $title";
    }
    return null;
  }

  String? alphabetValidation(String title, String value) {
    if (!RegExp(r'^[a-z A-Z]+$').hasMatch(value)) {
      return "Harap isi $title dengan abjad";
    }
    return null;
  }

  String? phoneNumberValidation(String title, String value) {
    if (!RegExp(r'^(?:628|08)[0-9]{9,15}$').hasMatch(value)) {
      return "$title tidak valid";
    }
    return null;
  }

  String? emailValidation(String title, String value) {
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return "$title tidak valid";
    }
    return null;
  }

  String? dateValidation(String title, String value) {
    if (!RegExp(
            r'(0[1-9]|[12][0-9]|3[01])(\/|\-)(0[1-9]|1[0-2])(\/|\-)(19|20)\d{2}')
        .hasMatch(value)) {
      return "$title tidak valid";
    }
    return null;
  }

  String? dateValidationYmd(String title, String value) {
    if (!RegExp(
            r'(19|20)\d{2}(\/|\-)(0[1-9]|1[0-2])(\/|\-)(0[1-9]|[12][0-9]|3[01])')
        .hasMatch(value)) {
      return "$title tidak valid";
    }
    return null;
  }

  String? alphaNumericValidation(String title, String value) {
    if (!RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value)) {
      return "Harap isi $title dengan abjad dan nomor";
    }
    return null;
  }

  String? numericValidation(String title, String value) {
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return "Harap isi $title dengan nomor";
    }
    return null;
  }

  String? passwordValidation(String title, String value) {
    if (!RegExp(
            r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&\_<\s+\_>])[A-Za-z\d@$!%*?&\_<\s+\_>]{8,}$')
        .hasMatch(value)) {
      return "Password harus mengandung minimal 8 karakter dengan huruf besar, kecil, angka, dan simbol";
    }
    return null;
  }

  String? validatorMandatory(String title, String? value, RegexType type) {
    if (value == null || value == "") {
      return "$title tidak boleh kosong";
    }
    switch (type) {
      case RegexType.defaultValidation:
        return defaultValidation(title, value);
      case RegexType.alphabet:
        return alphabetValidation(title, value);
      case RegexType.phoneNumber:
        return phoneNumberValidation(title, value);
      case RegexType.email:
        return emailValidation(title, value);
      case RegexType.date:
        return dateValidation(title, value);
      case RegexType.dateYmd:
        return dateValidationYmd(title, value);
      case RegexType.alphaNumeric:
        return alphaNumericValidation(title, value);
      case RegexType.numeric:
        return numericValidation(title, value);
      case RegexType.password:
        return passwordValidation(title, value);
    }
  }

  String? validatorOptional(String title, String? value, RegexType type) {
    if (value != null && value != "") {
      switch (type) {
        case RegexType.defaultValidation:
          return defaultValidation(title, value);
        case RegexType.alphabet:
          return alphabetValidation(title, value);
        case RegexType.phoneNumber:
          return phoneNumberValidation(title, value);
        case RegexType.email:
          return emailValidation(title, value);
        case RegexType.date:
          return dateValidation(title, value);
        case RegexType.dateYmd:
          return dateValidationYmd(title, value);
        case RegexType.alphaNumeric:
          return alphaNumericValidation(title, value);
        case RegexType.numeric:
          return numericValidation(title, value);
        case RegexType.password:
          return passwordValidation(title, value);
      }
    }
    return null;
  }
}
