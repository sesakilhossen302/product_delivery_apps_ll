import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/App_Routes/app_routes.dart';
import '../../../helper/shared_prefe/shared_prefe.dart';

class CustomButttonSignUpDesign extends StatelessWidget {
  const CustomButttonSignUpDesign({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await SharePrefsHelper.setBool(
            SharedPreferenceValue.isOnboarding, true);
        Get.toNamed(AppRoutes.createAccount);
      },
      child: Container(
        width: 295,
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xff139F25),
          borderRadius: BorderRadius.circular(26),
        ),
        child: const Center(
          child: Text(
            "Sign Up",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xffFFFFFF),
            ),
          ),
        ),
      ),
    );
  }
}
