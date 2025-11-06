import 'package:get/get.dart';

import '../Utils/AppConst/app_const.dart';
import '../core/App_Routes/app_routes.dart';
import '../helper/shared_prefe/shared_prefe.dart';



class ApiChecker {
  static void checkApi(Response response, {bool getXSnackBar = false}) async {
    if (response.statusCode == 401) {
      await SharePrefsHelper.remove(AppConstants.bearerToken);
      Get.offAllNamed(AppRoutes.createAccount);
    } else {
      //showCustomSnackBar(response.statusText!, getXSnackBar: getXSnackBar);
    }
  }
}