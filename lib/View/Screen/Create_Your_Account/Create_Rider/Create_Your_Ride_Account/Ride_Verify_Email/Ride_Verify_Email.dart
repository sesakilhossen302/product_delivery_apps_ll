import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:product_delivery_apps/View/Screen/Create_Your_Account/Create_Rider/Create_Your_Ride_Account/Ride_Verify_Email/Ride_Verify_Email_Controller.dart';

import '../../../../../../service/api_url.dart';
import '../../../../../Widgegt/Custom_design/Custom_Buttton_Design.dart';

class RideVerifyEmail extends StatefulWidget {
  const RideVerifyEmail({super.key});

  @override
  State<RideVerifyEmail> createState() => _RideVerifyEmailState();
}

class _RideVerifyEmailState extends State<RideVerifyEmail> {
  late final RideVerifyEmailController controller;
  bool isloading = false;

  @override
  void initState() {
    super.initState();
    controller = Get.put(RideVerifyEmailController());
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_sharp,
            color: Color(0xff333333),
          ),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 100),
              Text(
                "Email Verification",
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff139F25),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  "Enter the Email associated with "
                  "your account and we’ll send you OTP to Email"
                  " your verify",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff757575),
                  ),
                ),
              ),
              const SizedBox(height: 36),

              ///  phone
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    " Email",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff000000),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: "Enter Email",
                      labelStyle: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff989898),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              CustomButttonDesign(
                text: "Confirm",
                onPressed: () {
                  controller.RideverifyEmail(ApiConstant.RideforgetPassword);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
