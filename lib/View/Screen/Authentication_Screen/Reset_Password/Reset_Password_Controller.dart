import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_delivery_apps/service/api_client.dart';

import '../../../../core/App_Routes/app_routes.dart';

class ResetPasswordController extends GetxController {
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  validatePassword(String Url) async {
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (password.isEmpty || confirmPassword.isEmpty) {
      Get.snackbar("Error", "Please fill in both password fields",
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white);
      return false;
    }

    if (password.length < 6) {
      Get.snackbar("Weak Password", "Password must be at least 6 characters",
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white);
      return false;
    }

    if (password != confirmPassword) {
      Get.snackbar("Mismatch", "Passwords do not match",
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white);
      return false;
    }

  Map<String, String> body = {
    "newPassword": password,
    "confirmPassword": confirmPassword,
  };
    var response = await ApiClient.postData(Url, body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Get.snackbar("Success", "Password changed successfully");
      Get.offAllNamed(AppRoutes.signinpage);
    } else {
      Get.snackbar("","Failed to change password. try again later.");
    }
}
  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
