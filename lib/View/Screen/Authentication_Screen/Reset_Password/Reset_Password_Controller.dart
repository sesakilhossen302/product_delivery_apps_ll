import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_delivery_apps/service/api_client.dart';
import '../../../../Utils/AppConst/app_const.dart';
import '../../../../core/App_Routes/app_routes.dart';
import '../../../../helper/shared_prefe/shared_prefe.dart';

class ResetPasswordController extends GetxController {
  final currentPasswordController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  validatePassword(String url) async {
    final currentPassword = currentPasswordController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    /// Validation checks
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

    String? token = await SharePrefsHelper.getString(AppConstants.bearerToken);


    if (token == null || token.isEmpty) {
      Get.snackbar("Error", "User not logged in or token missing",
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white);
      return;
    }

    /// Headers
    Map<String, String> headers = {
      "Accept": "application/json",
      "Authorization": "Bearer $token",
    };

    /// Body
    Map<String, String> body = {
      "currentPassword": currentPassword,
      "newPassword": password,
      "confirmPassword": confirmPassword,
    };

    ///  API call (headers sho)
    var response = await ApiClient.postData(url, body, headers: headers);

    /// Response handle
    if (response.statusCode == 200 || response.statusCode == 201) {
      Get.snackbar("Success", "Password changed successfully",
          backgroundColor: Colors.green.withOpacity(0.8),
          colorText: Colors.white);
      Get.offAllNamed(AppRoutes.signinpage);
    } else {
      Get.snackbar("Error", "Failed to change password. Try again later.",
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white);
    }
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    currentPasswordController.dispose();
    super.onClose();
  }
}
