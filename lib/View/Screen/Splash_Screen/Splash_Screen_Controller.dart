import 'dart:async';
import 'package:get/get.dart';
import '../../../Utils/AppConst/app_const.dart';
import '../../../core/App_Routes/app_routes.dart';
import '../../../helper/shared_prefe/shared_prefe.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    startSplash();
  }

  void startSplash() async {
    Timer(const Duration(seconds: 4), () async {

      //String token = await SharePrefsHelper.getString(AppConstants.bearerToken);

      bool hasSeenOnboarding = await SharePrefsHelper.getBool(
          SharedPreferenceValue.isOnboarding) ?? false;

      // if (token.isNotEmpty) {
      //   Get.offNamed(AppRoutes.homePage); // Logged in
      // } else {
        if (hasSeenOnboarding) {
          Get.offNamed(AppRoutes.signinpage);
        } else {
          Get.offNamed(AppRoutes.slide); // Onboarding
        }
      //}

    }
      );
  }
}
