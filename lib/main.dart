import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'View/Screen/Onboarding_Screen/Onboarding_Screen1_Controller.dart';
import 'View/Screen/Splash_Screen/Splash_Screen_Controller.dart';
import 'core/App_Routes/app_routes.dart';
void main(){
  ///Dependency Injection
  Get.put(SplashController());
  Get.put(OnboardingScreen1Controller());
  runApp(MyApp());
}


class MyApp extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      getPages: AppRoutes.routes,
    );
  }
}
