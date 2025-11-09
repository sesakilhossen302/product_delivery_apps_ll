import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../View/Screen/Authentication_Screen/Forgot_Password/Forgot_Password_Controller.dart';
import '../../View/Screen/Authentication_Screen/OTP_Screen/OTP_Controller.dart';
import '../../View/Screen/Authentication_Screen/Reset_Password/Reset_Password_Controller.dart';
import '../../View/Screen/Authentication_Screen/Sign_In/Sign_In_Page_Controller.dart';
import '../../View/Screen/Create_Your_Account/Create_Rider/Create_Your_Ride_Account/Create_Your_Ride_Account_Controllar.dart';
import '../../View/Screen/Create_Your_Account/Create_Rider/Create_Your_Ride_Account/Ride_OTP/Ride_OTP_Controllar.dart';
import '../../View/Screen/Create_Your_Account/Create_Rider/Create_Your_Ride_Account/Ride_Verify_Email/Ride_Verify_Email_Controller.dart';
import '../../View/Screen/Create_Your_Account/Create_User/Create_Your_Account_Controller.dart';
import '../../View/Screen/Create_Your_Account/Create_User/OTP_Verify_Email/OTP_Sign_Up_Controller.dart';
//import '../../View/Screen/Create_Your_Account/Create_User/Verify_email/OTP_Verify_Email/OTP_Sign_Up_Controller.dart';
import '../../View/Screen/Create_Your_Account/Create_User/Verify_email/Verify_Email_Controller.dart';
import '../../View/Screen/Home_Page_Screen/Home_Page_Screen_Controller.dart';
import '../../View/Screen/Onboarding_Screen/Onboarding_Screen1_Controller.dart';
import '../../View/Screen/Splash_Screen/Splash_Screen_Controller.dart';


class DependencyInjection {
  static void init() {
    Get.put(SplashController(), permanent:true);
    Get.put(OnboardingScreen1Controller(), permanent:true);
    Get.put(CreateYourAccountController(), permanent:true);
    Get.put(ForgotPasswordController(), permanent:true);
    Get.put(OTPController(), permanent:true);
    Get.put(ResetPasswordController(), permanent:true);
    Get.put(SignInController(), permanent:true);
    Get.put(HomePageScreenController(), permanent:true);
    Get.put(VerifyEmailController(), permanent:true);
    Get.put(OtpSignUpController(), permanent:true);
    Get.put(CreateYourRideAccountController(), permanent:true);
    Get.put(RideOtpController(), permanent:true);
    Get.put(RideVerifyEmailController(), permanent:true);

  }
}