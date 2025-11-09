import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../service/api_url.dart';
import 'Ride_OTP_Controllar.dart';
import '../../../../../Widgegt/Custom_design/Custom_Buttton_Design.dart';

class RideOtp extends StatelessWidget {
  final String email;
  RideOtp({super.key, required this.email});

  final RideOtpController controller = Get.put(RideOtpController());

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
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 80),
                  Text("OTP sent to $email",
                      style: const TextStyle(fontSize: 14, color: Colors.black)),
                  const SizedBox(height: 16),
                  const Text(
                    "Enter the 4-digit code sent to your registered email.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Color(0xff757575)),
                  ),
                  const SizedBox(height: 36),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (i) {
                      return Container(
                        width: 58,
                        height: 58,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        child: TextField(
                          controller: controller.otpControllers[i],
                          focusNode: controller.focusNodes[i],
                          keyboardType: TextInputType.number,
                          maxLength: 1,
                          textAlign: TextAlign.center,
                          decoration: const InputDecoration(
                              counterText: "", border: OutlineInputBorder()),
                          onChanged: (v) {
                            if (v.isNotEmpty && i < 3) {
                              controller.focusNodes[i + 1].requestFocus();
                            } else if (v.isEmpty && i > 0) {
                              controller.focusNodes[i - 1].requestFocus();
                            }
                          },
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 24),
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
                        color: controller.secondsRemaining.value > 0
                            ? Colors.grey
                            : const Color(0xff139F25),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  CustomButttonDesign(
                    text: "Verify",
                    onPressed: () {
                      controller.RideverifyOTP(ApiConstant.RideverifyGmail, email);
                    },
                  ),
                ],
              ),
            ),
            if (controller.isLoading.value)
              Container(
                color: Colors.black26,
                child: const Center(
                    child: CircularProgressIndicator(color: Color(0xff139F25))),
              ),
          ],
        );
      }),
    );
  }
}
