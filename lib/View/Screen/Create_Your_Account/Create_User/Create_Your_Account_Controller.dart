import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/App_Routes/app_routes.dart';
import '../../../../service/api_client.dart';

class CreateYourAccountController extends GetxController {
  int buttonIndex = 0;
  //RxString selectedRole = "USER".obs;

  void setButtonIndex(int index) {
    buttonIndex = index;
    update();
  }

  // void selectRole(String role) {
  //   selectedRole.value = role;
  // }

  // Text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Agree checkbox as observable
  final agree = false.obs;

  // simple email regex
  final _emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");



  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  bool _isEmailValid(String email) => _emailRegex.hasMatch(email);

  void toggleAgree(bool? v) => agree.value = v ?? false;



  bool isloading=false;

  createAccount(String Url) async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final phone = phoneController.text.trim();
    final pass = passwordController.text.trim();
    final confirm = confirmPasswordController.text.trim();

    //  Validation checks first
    if (name.isEmpty) {
      _showError("Please enter your full name");
      return;
    }
    if (email.isEmpty) {
      _showError("Please enter your email address");
      return;
    }
    if (!_isEmailValid(email)) {
      _showError("Please enter a valid email address");
      return;
    }
    if (phone.isEmpty) {
      _showError("Please enter your phone number");
      return;
    }
    if (phone.length < 8) {
      _showError("Please enter a valid phone number");
      return;
    }
    if (pass.isEmpty) {
      _showError("Please enter a password");
      return;
    }
    if (pass.length < 6) {
      _showError("Password must be at least 6 characters");
      return;
    }
    if (confirm.isEmpty) {
      _showError("Please confirm your password");
      return;
    }
    if (pass != confirm) {
      _showError("Passwords do not match");
      return;
    }
    if (!agree.value) {
      _showError("Please accept Terms and Privacy Policy");
      return;
    }

    //  If all validation passes, now call API
    isloading = true;
    update();

    Map<String, String> body = {
      "name": name,
      "role": "USER",
      "email": email,
      "contact": phone,
      "countryCode": "+880",
      "password": pass,
      "location": "Dhaka, Bangladesh"
    };

    var response = await ApiClient.postData(Url, body);

    isloading = false;
    update();

    if (response.statusCode == 200 || response.statusCode == 201) {
      Get.snackbar("Success", "Account created successfully");



      Get.toNamed(AppRoutes.verifyEmail);
    } if(response.statusCode==501 || response.statusCode==502){
      Get.snackbar("", "Something went wrong, Please try again later");
    }
  }


  void _showError(String message) {
    Get.snackbar(
      "Error",
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withOpacity(0.05),
    );
  }
}
