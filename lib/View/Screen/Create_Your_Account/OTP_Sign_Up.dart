import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/App_Routes/app_routes.dart';
import '../../../service/api_client.dart';
import '../../../service/api_url.dart';
import '../../Widgegt/Custom_design/Custom_Buttton_Design.dart';

class OtpSignUp extends StatefulWidget {
  const OtpSignUp({super.key});

  @override
  State<OtpSignUp> createState() => _OtpSignUpState();
}

class _OtpSignUpState extends State<OtpSignUp> {
  final List<TextEditingController> _controllers =
  List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  bool isloading = false;
  int secondsRemaining = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining > 0) {
        setState(() {
          secondsRemaining--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void resetTimer() {
    setState(() {
      secondsRemaining = 60;
    });
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var c in _controllers) c.dispose();
    for (var f in _focusNodes) f.dispose();
    super.dispose();
  }

  Future<void> oneTimeCode(String url) async {
    final otp = _controllers.map((c) => c.text).join().trim();

    if (otp.length < 4) {
      Get.snackbar("Error", "Please enter complete OTP");
      return;
    }

    setState(() => isloading = true);

    Map<String, String> body = {
      "oneTimeCode": otp,
    };

    try {
      final response = await ApiClient.postData(url, body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar("Success", "OTP Verified Successfully");
        Get.offAllNamed(AppRoutes.homePage);
      } else {
        Get.snackbar("Error", "Invalid OTP");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      setState(() => isloading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon:
          const Icon(Icons.arrow_back_ios_sharp, color: Color(0xff333333)),
          onPressed: () {
            Get.back();
          }
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 100),
                  const Text(
                    "Verify OTP",
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff139F25),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      "Enter the 4-digit code sent to your registered email address.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff757575),
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),

                  //  OTP input boxes
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (index) {
                      return Container(
                        width: 58,
                        height: 58,
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        child: TextField(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          decoration: const InputDecoration(
                            counterText: "",
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (value) {
                            if (value.isNotEmpty && index < 3) {
                              _focusNodes[index + 1].requestFocus();
                            } else if (value.isEmpty && index > 0) {
                              _focusNodes[index - 1].requestFocus();
                            }
                          },
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 28),
                  const Text(
                    "A code has been sent to your email address",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff3A3A3A),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Countdown timer text
                  Text(
                    secondsRemaining > 0
                        ? "Resend in 00:${secondsRemaining.toString().padLeft(2, '0')}"
                        : "Didn’t get code? Resend Now",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: secondsRemaining > 0
                          ? const Color(0xff139F25)
                          : Colors.redAccent,
                    ),
                  ),

                  // Resend button (only active when time = 0)
                  if (secondsRemaining == 0)
                    TextButton(
                      onPressed: () {
                        resetTimer();
                        //  Resend OTP API call here
                        Get.snackbar("OTP", "OTP resent successfully!");
                      },
                      child: const Text(
                        "Resend OTP",
                        style: TextStyle(
                          color: Color(0xff139F25),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                  const SizedBox(height: 24),
                  CustomButttonDesign(
                    text: "Verify",
                    onPressed: () {
                      oneTimeCode(ApiConstant.verifyGmail);
                    },
                  ),
                ],
              ),
            ),
          ),

          if (isloading)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(color: Color(0xff139F25)),
              ),
            ),
        ],
      ),
    );
  }
}
