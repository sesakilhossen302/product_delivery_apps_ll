import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../service/api_client.dart';
import '../../../../service/api_url.dart';
import '../OTP_Screen/OTP_Screen.dart';  // OTP Screen import

class ForgotPasswordController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  var isLoading = false.obs;

  bool _isValidEmail(String input) {
    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    return emailRegex.hasMatch(input);
  }

  void sendOTP(String apiUrl) async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      Get.snackbar("Missing Info", "Please enter your email",
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    if (!_isValidEmail(email)) {
      Get.snackbar("Invalid Email", "Please enter a valid email",
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    try {
      isLoading.value = true;
      final response = await ApiClient.postData(apiUrl, {"email": email});
      print(response.body);

    // Forgot_Password_Controller.dart (important part)
    if (response.statusCode == 200 || response.statusCode == 201) {
    Get.snackbar("Success", "OTP sent to $email");

    Get.to(() => OtpScreen(email: email));
    }

    else {
        Get.snackbar("Error", "Failed to send OTP");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
