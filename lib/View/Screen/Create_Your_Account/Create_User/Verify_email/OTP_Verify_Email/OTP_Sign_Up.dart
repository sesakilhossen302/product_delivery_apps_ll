import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_delivery_apps/service/api_url.dart';

import '../../../../../Widgegt/Custom_design/Custom_Buttton_Design.dart';
import 'OTP_Sign_Up_Controller.dart';


class OtpSignUp extends StatelessWidget {
  final String email; // Verify email theke asbe
  OtpSignUp({super.key, required this.email});

  final OtpSignUpController controller = Get.put(OtpSignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("OTP Verification", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Obx(() {
        return Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const SizedBox(height: 80),
                    // Email display (readonly)
                    Text("OTP sent to $email", style: const TextStyle(fontSize: 14)),
                    const SizedBox(height: 16),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        "Enter the 4-digit code sent to your registered email address.",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: Color(0xff757575)),
                      ),
                    ),
                    const SizedBox(height: 36),

                    // OTP boxes
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(4, (index) {
                        return Container(
                          width: 58,
                          height: 58,
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          child: TextField(
                            controller: controller.otpControllers[index],
                            focusNode: controller.focusNodes[index],
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            maxLength: 1,
                            decoration: const InputDecoration(counterText: "", border: OutlineInputBorder()),
                            onChanged: (value) {
                              if (value.isNotEmpty && index < 3) {
                                controller.focusNodes[index + 1].requestFocus();
                              } else if (value.isEmpty && index > 0) {
                                controller.focusNodes[index - 1].requestFocus();
                              }
                            },
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 24),

                    // Resend OTP (pass email)
                    GestureDetector(
                      onTap: controller.secondsRemaining.value == 0
                          ? () => controller.resendOTP(ApiConstant.resendOtp, email)
                          : null,
                      child: Text(
                        controller.secondsRemaining.value > 0
                            ? "Resend in 00:${controller.secondsRemaining.value.toString().padLeft(2, '0')}"
                            : "Didn’t get code? Resend Now",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: controller.secondsRemaining.value > 0 ? const Color(0xff139F25) : Colors.redAccent,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Verify button: pass email along with OTP
                    CustomButttonDesign(
                      text: "Verify",
                      onPressed: () {
                        controller.verifyOTP(ApiConstant.verifyGmail, email);
                      },
                    ),
                  ],
                ),
              ),
            ),

            if (controller.isLoading.value)
              Container(
                color: Colors.black.withOpacity(0.3),
                child: const Center(child: CircularProgressIndicator(color: Color(0xff139F25))),
              ),
          ],
        );
      }),
    );
  }
}
