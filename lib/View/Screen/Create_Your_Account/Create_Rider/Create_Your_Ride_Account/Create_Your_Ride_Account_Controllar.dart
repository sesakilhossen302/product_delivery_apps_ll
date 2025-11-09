import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../../../../service/api_url.dart';
import 'Ride_OTP/ride_OTP.dart';

class CreateYourRideAccountController extends GetxController {
  Rx<File?> selectedFile = Rx<File?>(null);
  RxList<int>? selectedFileBytes;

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
  RxBool isLoading = false.obs;
  final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  bool _isEmailValid(String email) => _emailRegex.hasMatch(email);
  void toggleAgree(bool? v) => agree.value = v ?? false;

  /// File picker
  Future<void> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png'],
      withData: true,
    );

    if (result != null && result.files.isNotEmpty) {
      PlatformFile file = result.files.first;

      if (file.size > 10 * 1024 * 1024) {
        _showError("File size should be less than 10 MB");
        return;
      }

      if (file.bytes != null) {
        selectedFileBytes = RxList<int>(file.bytes!);
      }

      if (file.path != null) {
        selectedFile.value = File(file.path!);
      }

      Get.snackbar("Success", "${file.name} selected");
    }
  }

  String _getMimeType(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    switch (ext) {
      case 'png':
        return 'png';
      case 'jpg':
      case 'jpeg':
      default:
        return 'jpeg';
    }
  }

  /// ✅ Rider Account Create API
  Future<void> createRideAccount() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final phone = phoneController.text.trim();
    final pass = passwordController.text.trim();
    final confirm = confirmPasswordController.text.trim();
    final location = locationController.text.trim();
    final nid = nidController.text.trim();
    final vehicleType = vehicleTypeController.text.trim();
    final vehicleModel = vehicleModelController.text.trim();
    final registrationNumber = registrationNumberController.text.trim();

    if (name.isEmpty) return _showError("Please enter your full name");
    if (email.isEmpty || !_isEmailValid(email)) return _showError("Invalid email");
    if (phone.isEmpty) return _showError("Please enter your phone number");
    if (pass.isEmpty || pass.length < 6) return _showError("Password too short");
    if (confirm != pass) return _showError("Passwords do not match");
    if (location.isEmpty) return _showError("Enter your location");
    if (nid.isEmpty) return _showError("Enter NID number");
    if (vehicleType.isEmpty) return _showError("Enter vehicle type");
    if (vehicleModel.isEmpty) return _showError("Enter vehicle model");
    if (registrationNumber.isEmpty) return _showError("Enter registration number");
    if (selectedFile.value == null && selectedFileBytes == null)
      return _showError("Upload your driving license");
    if (!agree.value) return _showError("You must accept terms and privacy policy");

    try {
      isLoading.value = true;
      final url = Uri.parse("${ApiConstant.baseUrl}${ApiConstant.RidersignUp}");
      var request = http.MultipartRequest('POST', url);

      request.fields.addAll({
        "name": name,
        "role": "RIDER",
        "contact": phone,
        "email": email,
        "password": pass,
        "location": location,
        "nid": nid,
        "vehicleType": vehicleType,
        "vehicleModel": vehicleModel,
        "registrationNumber": registrationNumber,
        "countryCode": "+880",
      });

      // License file
      if (selectedFileBytes != null && selectedFileBytes!.isNotEmpty) {
        final fileName = selectedFile.value?.path.split('/').last ?? 'license.jpg';
        request.files.add(http.MultipartFile.fromBytes(
          'drivingLicense',
          selectedFileBytes!,
          filename: fileName,
          contentType: MediaType('image', _getMimeType(fileName)),
        ));
      } else if (selectedFile.value != null) {
        final fileName = selectedFile.value!.path.split('/').last;
        request.files.add(await http.MultipartFile.fromPath(
          'drivingLicense',
          selectedFile.value!.path,
          contentType: MediaType('image', _getMimeType(fileName)),
        ));
      }

      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      isLoading.value = false;

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar("Success", "Account created successfully");
        //  Email auto-pass kore OTP page e pathai dibe
        Get.offAll(() => RideOtp(email: email));
      } else {
        final msg = jsonDecode(responseBody)['message'] ?? 'Registration failed';
        _showError(msg);
      }
    } catch (e) {
      isLoading.value = false;
      _showError("Something went wrong: $e");
    }
  }

  void _showError(String message) {
    Get.snackbar("Error", message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.1),
        colorText: Colors.black);
  }
}
