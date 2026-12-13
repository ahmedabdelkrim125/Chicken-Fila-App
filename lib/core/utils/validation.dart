import '../l10n/app_localizations.dart';

class Validation {
  Validation._();

  static final RegExp _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
  static final RegExp _phoneRegex = RegExp(r'^01[0125][0-9]{8}$');
  static final RegExp _letterRegex = RegExp(r'\p{L}', unicode: true);
  static final RegExp _digitRegex = RegExp(r'[0-9]');

  static String? notEmpty(
    String? value,
    AppLocalizations l10n, [
    String? message,
  ]) {
    if (value == null || value.trim().isEmpty) {
      return message ?? l10n.fieldRequired;
    }
    return null;
  }

  static String? name(String? value, AppLocalizations l10n) {
    final error = notEmpty(value, l10n, l10n.nameRequired);
    if (error != null) return error;
    if (value!.trim().length < 3) {
      return l10n.nameTooShort;
    }
    return null;
  }

  static String? email(String? value, AppLocalizations l10n) {
    final error = notEmpty(value, l10n, l10n.emailRequired);
    if (error != null) return error;
    if (!_emailRegex.hasMatch(value!.trim())) {
      return l10n.emailInvalid;
    }
    return null;
  }

  static String? phone(String? value, AppLocalizations l10n) {
    final error = notEmpty(value, l10n, l10n.phoneRequired);
    if (error != null) return error;
    if (!_phoneRegex.hasMatch(value!.trim())) {
      return l10n.phoneInvalid;
    }
    return null;
  }

  static String? loginPassword(String? value, AppLocalizations l10n) {
    return notEmpty(value, l10n, l10n.passwordRequired);
  }

  static String? password(String? value, AppLocalizations l10n) {
    final error = notEmpty(value, l10n, l10n.passwordRequired);
    if (error != null) return error;
    if (value!.length < 8) {
      return l10n.passwordTooShort;
    }
    if (!_letterRegex.hasMatch(value) || !_digitRegex.hasMatch(value)) {
      return l10n.passwordNeedsLetterAndDigit;
    }
    return null;
  }

  static String? Function(String?) confirmPassword(
    String Function() password,
    AppLocalizations l10n,
  ) {
    return (value) {
      final error = notEmpty(value, l10n, l10n.confirmPasswordRequired);
      if (error != null) return error;
      if (value != password()) return l10n.passwordsDoNotMatch;
      return null;
    };
  }
}
