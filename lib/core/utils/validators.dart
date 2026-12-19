import 'package:get/get.dart';

class Validators {
  Validators._();

  static String? requiredField(String? v) =>
      (v == null || v.trim().isEmpty) ? 'err_required'.tr : null;

  static String? email(String? v) {
    if (v == null || v.trim().isEmpty) return 'err_required'.tr;
    if (!GetUtils.isEmail(v.trim())) return 'err_invalid_email'.tr;
    return null;
  }

  static String? password(String? v) {
    if (v == null || v.isEmpty) return 'err_required'.tr;
    if (v.length < 8) return 'err_short_password'.tr;
    return null;
  }

  static String? confirmPassword(String? v, String orig) {
    if (v == null || v.isEmpty) return 'err_required'.tr;
    if (v != orig) return 'err_password_mismatch'.tr;
    return null;
  }
}
