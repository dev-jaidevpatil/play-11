import 'package:get/get.dart';

class AuthController extends GetxController {
  final phoneNumber = ''.obs;
  final otp = ''.obs;
  final resendSeconds = 30.obs;

  void setPhoneNumber(String value) {
    phoneNumber.value = value.trim();
  }

  void setOtp(String value) {
    otp.value = value.trim();
  }

  bool get canSendOtp => phoneNumber.value.length == 10;

  bool get canVerifyOtp => otp.value.length == 6;

  bool get isExistingUser {
    // Replace this with the API response when auth is connected.
    return !phoneNumber.value.startsWith('9');
  }
}
