import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../Utils/AppConst/app_const.dart';
import '../../../../core/App_Routes/app_routes.dart';
import '../../../../helper/shared_prefe/shared_prefe.dart';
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

      await SharePrefsHelper.setString(
          AppConstants.bearerToken, response.body["data"]["token"]);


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





}
