import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/App_Routes/app_routes.dart';
import '../../../../service/api_client.dart';
import '../../../../service/api_url.dart';
import 'dart:convert';

class OTPController extends GetxController {
  /// OTP 4 TextEditingController
  final List<TextEditingController> otpControllers = List.generate(4, (_) => TextEditingController());

  /// Focus nodes
  final List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());

  /// Loading & timer
  var isLoading = false.obs;
  var secondsRemaining = 60.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  /// Timer start
  void startTimer() {
    _timer?.cancel();
    secondsRemaining.value = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        timer.cancel();
      }
    });
  }

  /// Resend OTP API - now requires apiUrl and email
  Future<void> resendOTP(String apiUrl, String email) async {
    if (email.isEmpty) {
      Get.snackbar("Error", "Email missing for resend");
      return;
    }
    startTimer();
    try {
      isLoading.value = true;
      Map<String, dynamic> body = {"email": email};
      final response = await ApiClient.postData(apiUrl, body);
      print("Resend response: ${response.body}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar("Success", "OTP resent successfully to $email");
      } else {
        Get.snackbar("Error", "Failed to resend OTP");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// Verify OTP API call - now requires apiUrl and email


  Future<void> verifyOTP(String apiUrl, String email) async {
    String otpText = otpControllers.map((e) => e.text.trim()).join();

    if (otpText.length < 4) {
      Get.snackbar("Error", "Please enter complete OTP");
      return;
    }

    if (email.isEmpty) {
      Get.snackbar("Error", "Email missing");
      return;
    }

    int otp;
    try {
      otp = int.parse(otpText); // Convert string to number
    } catch (e) {
      Get.snackbar("Error", "Invalid OTP format");
      return;
    }

    try {
      isLoading.value = true;

      Map<String, dynamic> body = {
        "email": email,
        "oneTimeCode": otp, // number
      };

      final response = await ApiClient.postData(
        apiUrl,
        jsonEncode(body), // <-- important: serialize number correctly
        headers: {"Content-Type": "application/json"},
      );

      print("Verify response: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar("Success", "OTP Verified Successfully");
        Get.offAllNamed(AppRoutes.resetPassword);
      } else {
        Get.snackbar("Error", "Invalid OTP");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }




  @override
  void onClose() {
    for (var c in otpControllers) c.dispose();
    for (var f in focusNodes) f.dispose();
    _timer?.cancel();
    super.onClose();
  }
}
