import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../../../core/App_Routes/app_routes.dart';
import '../../../../../service/api_url.dart'; //  corrected import

class CreateYourRideAccountController extends GetxController {
  Rx<File?> selectedFile = Rx<File?>(null);

  /// Text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final locationController = TextEditingController();
  final nidController = TextEditingController();
  final vehicleTypeController = TextEditingController();
  final vehicleModelController = TextEditingController();
  final registrationNumberController = TextEditingController();

  final agree = false.obs;
  final _emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");

  bool isloading = false;

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    locationController.dispose();
    nidController.dispose();
    vehicleTypeController.dispose();
    vehicleModelController.dispose();
    registrationNumberController.dispose();
    super.onClose();
  }

  bool _isEmailValid(String email) => _emailRegex.hasMatch(email);

  void toggleAgree(bool? v) => agree.value = v ?? false;

  /// Pick file (PDF/JPG/PNG)
  Future<void> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png'],
      withData: true,
    );

    if (result != null) {
      PlatformFile file = result.files.first;

      if (file.size > 10 * 1024 * 1024) {
        Get.snackbar("Error", "File size should be less than 10 MB");
        return;
      }

      selectedFile.value = File(file.path!);
      Get.snackbar("Success", "${file.name} selected");
    }
  }

  /// Create Rider Account API Call
  // Future<void> createRideAccount(String url) async {
  //   final name = nameController.text.trim();
  //   final email = emailController.text.trim();
  //   final phone = phoneController.text.trim();
  //   final pass = passwordController.text.trim();
  //   final confirm = confirmPasswordController.text.trim();
  //   final location = locationController.text.trim();
  //   final nid = nidController.text.trim();
  //   final vehicleType = vehicleTypeController.text.trim();
  //   final vehicleModel = vehicleModelController.text.trim();
  //   final registrationNumber = registrationNumberController.text.trim();
  //
  //   /// Validation
  //   if (name.isEmpty) return _showError("Please enter your full name");
  //   if (email.isEmpty) return _showError("Please enter your email address");
  //   if (!_isEmailValid(email)) return _showError("Please enter a valid email address");
  //   if (phone.isEmpty) return _showError("Please enter your phone number");
  //   if (phone.length < 8) return _showError("Please enter a valid phone number");
  //   if (pass.isEmpty) return _showError("Please enter a password");
  //   if (pass.length < 6) return _showError("Password must be at least 6 characters");
  //   if (confirm.isEmpty) return _showError("Please confirm your password");
  //   if (pass != confirm) return _showError("Passwords do not match");
  //   if (location.isEmpty) return _showError("Please enter your Location");
  //   if (nid.isEmpty) return _showError("Please enter NID Number");
  //   if (nid.length < 9) return _showError("Please enter a valid NID Number");
  //   if (vehicleType.isEmpty) return _showError("Please enter Vehicle Type");
  //   if (vehicleModel.isEmpty) return _showError("Please enter your Vehicle Model");
  //   if (registrationNumber.isEmpty) return _showError("Please enter Registration Number");
  //   if (selectedFile.value == null) return _showError("Please upload your Driving License");
  //   if (!agree.value) return _showError("Please accept Terms and Privacy Policy");
  //
  //   try {
  //     isloading = true;
  //     update();
  //
  //     /// ensure full URL is used
  //     final fullUrl = Uri.parse("${ApiConstant.baseUrl}${ApiConstant.RiderSignUp}");
  //
  //     var request = http.MultipartRequest('POST', fullUrl);
  //
  //     request.fields.addAll({
  //       "name": name,
  //       "role": "RIDER",
  //       "contact": phone,
  //       "email": email,
  //       "password": pass,
  //       "location": location,
  //       "nid": nid,
  //       "vehicleType": vehicleType,
  //       "vehicleModel": vehicleModel,
  //       "registrationNumber": registrationNumber,
  //       "countryCode": "+880",
  //     });
  //
  //     request.files.add(
  //       await http.MultipartFile.fromPath(
  //         'drivingLicense',
  //         selectedFile.value!.path,
  //       ),
  //     );
  //
  //     var response = await request.send();
  //
  //     isloading = false;
  //     update();
  //
  //     var responseBody = await response.stream.bytesToString();
  //     print("Response status: ${response.statusCode}");
  //     print("Response body: $responseBody");
  //
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       Get.snackbar("Success", "Account created successfully");
  //       // Get.toNamed(AppRoutes.verifyEmail);
  //     } else {
  //       Get.snackbar("Error", "Something went wrong: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     isloading = false;
  //     update();
  //     Get.snackbar("Error", "Upload failed: $e");
  //   }
  // }

  void _showError(String message) {
    Get.snackbar(
      "Error",
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withOpacity(0.1),
      colorText: Colors.black,
    );
  }
}
