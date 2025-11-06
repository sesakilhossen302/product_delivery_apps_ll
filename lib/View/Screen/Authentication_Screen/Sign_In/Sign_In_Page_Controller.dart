import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/App_Routes/app_routes.dart';
import '../../../../service/api_client.dart';
import '../../../../service/api_url.dart';


class SignInController extends GetxController {
  /// Text controllers
  final TextEditingController emailPhoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  /// Password visibility
  final RxBool isObscure = true.obs;

  bool isloading=false;

  signIn( String Url) async{

    isloading=true;
    update();

    Map<String, String> body={
      "email":"${emailPhoneController.text}",
      "password":"${passwordController.text}"

    };
    var response = await ApiClient.postData(Url, body);
    if(response.statusCode==200 || response.statusCode==201){
      Get.snackbar("Success", "Login Successfully");
      Get.toNamed(AppRoutes.homePage);
      isloading=false;
      update();
    } else{
      Get.snackbar("Error", "Give the correct value");
      isloading=false;
      update();

    }

  }

  @override
  void onClose() {
    emailPhoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  /// Toggle password visibility
  void toggleObscure() {
    isObscure.value = !isObscure.value;
  }





  /// Main sign in logic
  // void signIn() {
  //    ApiConstant.signIn;
  //   final raw = emailPhoneController.text.trim();
  //   final password = passwordController.text;
  //
  //   /// Validate presence
  //   if (raw.isEmpty) {
  //     Get.snackbar(
  //       "Missing Info",
  //       "Please enter your email or phone number.",
  //       snackPosition: SnackPosition.BOTTOM,
  //     );
  //     return;
  //   }
  //
  //   if (password.isEmpty) {
  //     Get.snackbar(
  //       "Missing Password",
  //       "Please enter your password.",
  //       snackPosition: SnackPosition.BOTTOM,
  //     );
  //     return;
  //   }
  //
  //   ///  email or phone and validate
  //   if (raw.contains('@')) {
  //     /// treat as email
  //     if (!_isValidEmail(raw)) {
  //       Get.snackbar(
  //         "Invalid Email",
  //         "Please enter a valid email address.",
  //         snackPosition: SnackPosition.BOTTOM,
  //       );
  //       return;
  //     }
  //   } else {
  //     /// treat as phone
  //     if (!_isValidPhone(raw)) {
  //       Get.snackbar(
  //         "Invalid Phone",
  //         "Please enter a valid phone number (digits only).",
  //         snackPosition: SnackPosition.BOTTOM,
  //       );
  //       return;
  //     }
  //   }
  //
  //   Get.toNamed(AppRoutes.homePage);
  // }
}
