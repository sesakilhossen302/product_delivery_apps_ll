import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_delivery_apps/View/Screen/Create_Your_Account/Create_Rider/Create_Your_Ride_Account/Create_Your_Ride_Account_Controllar.dart';
import 'package:product_delivery_apps/core/App_Routes/app_routes.dart';

import '../../../../Widgegt/Custom_design/Continue_with_Google_Button.dart';
import '../../../../Widgegt/Custom_design/Custom_Buttton_Design.dart';

class CreateYourRideAccount extends StatefulWidget {
  const CreateYourRideAccount({super.key});

  @override
  State<CreateYourRideAccount> createState() => _CreateYourRideAccountState();
}

class _CreateYourRideAccountState extends State<CreateYourRideAccount> {
  // Use GetX controller
  final CreateYourRideAccountController authController = Get.put(
    CreateYourRideAccountController(),
  );

  // local UI visibility toggles
  bool _isObscure = true;
  bool _isObscure2 = true;

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xff139F25);
    const Color grayText = Color(0xff757575);

    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 100),
              const Text(
                "Create Your Rider Account",
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  "Join us to explore top Canadian-made products, "
                      "exclusive deals, and great rewards",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: grayText,
                  ),
                ),
              ),
              const SizedBox(height: 19),
              const Text(
                "Select your role",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: grayText,
                ),
              ),
              const SizedBox(height: 16),

              // Role selection buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// User Button (Navigates away)
                  GestureDetector(
                    onTap: () {
                      // Navigate back to the general User registration screen
                      Get.toNamed(AppRoutes.createAccount);
                    },
                    child: Container(
                      width: 141,
                      height: 48,
                      decoration: BoxDecoration(
                          color: const Color(0xffFFFFFF),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: primaryColor, width: 1)),
                      child: const Center(
                        child: Text(
                          "User",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  /// Rider Button (Currently Selected)
                  Container(
                    width: 141,
                    height: 48,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: primaryColor),
                    child: const Center(
                      child: Text(
                        "Rider",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                ],
              ),

              const SizedBox(height: 23),

              // Form fields using controller
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Full Name",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: authController.nameController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      labelText: "Enter your full name",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    "Phone",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: authController.phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: "Enter your phone number",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    "Email",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: authController.emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: "Enter your email address",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    "Password",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: authController.passwordController,
                    obscureText: _isObscure2,
                    decoration: InputDecoration(
                      labelText: "Enter Password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isObscure2 ? Icons.visibility_off : Icons.visibility,
                        ),
                        onPressed: () =>
                            setState(() => _isObscure2 = !_isObscure2),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                  const Text(
                    "Confirm Password",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: authController.confirmPasswordController,
                    obscureText: _isObscure,
                    decoration: InputDecoration(
                      labelText: "Confirm Password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isObscure ? Icons.visibility_off : Icons.visibility,
                        ),
                        onPressed: () =>
                            setState(() => _isObscure = !_isObscure),
                      ),
                    ),
                  ),
                  ///loc
                  const SizedBox(height: 16),
                  const Text(
                    "Location",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: authController.locationController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      labelText: "Enter your Location",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  /// nid
                  const SizedBox(height: 16),
                  const Text(
                    "NID Number",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: authController.nidController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Enter your NID Number",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  /// vehicle
                  const SizedBox(height: 16),
                  const Text(
                    "Vehicle Type",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: authController.vehicleTypeController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      labelText: "Enter your Vehicle Type (Car, Bike, Truck)",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  /// brand
                  const SizedBox(height: 16),
                  const Text(
                    "Vehicle Model",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: authController.vehicleModelController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      labelText: "Enter your Vehicle Model (Toyota, Honda, Ford, Yamaha)",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  /// redistar
                  const SizedBox(height: 16),
                  const Text(
                    "Registration Number",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: authController.registrationNumberController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      labelText: "Enter your Registration Number",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// laises
                  const Text("Driving License *"),
                  const SizedBox(height: 5),
                  const Text("Upload 1 Supported File Max 10 MB"),
                  const SizedBox(height: 14),
                  Obx(
                        () => ElevatedButton.icon(
                      onPressed: () {
                        authController.pickFile();
                      },
                      icon: const Icon(Icons.upload_file),
                      label: Text(authController.selectedFile.value == null ? "Add file" : "Change file"),
                    ),
                  ),
                  Obx(
                        () => authController.selectedFile.value != null
                        ? Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text("Selected: ${authController.selectedFile.value!.path.split('/').last}"),
                    )
                        : const SizedBox.shrink(),
                  ),

                  const SizedBox(height: 19),
                  Row(
                    children: [
                      Obx(
                            () => Checkbox(
                          value: authController.agree.value,
                          onChanged: (val) => authController.toggleAgree(val),
                        ),
                      ),
                      const Text(
                        "I agree to the",
                        style: TextStyle(
                          color: grayText,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        "Terms and Conditions",
                        style: TextStyle(
                          color: Color(0xff333333),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        "and",
                        style: TextStyle(
                          color: grayText,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Expanded(
                        child: Text(
                          "Privacy Policy.",
                          style: TextStyle(
                            color: Color(0xff333333),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 19),

                  // Use your custom button and call controller.createRideAccount()
                  Obx(
                        () => authController.isLoading.value
                        ? const Center(child: CircularProgressIndicator(color: primaryColor))
                        : CustomButttonDesign(
                      text: "Continue",
                      onPressed: () {
                        authController.createRideAccount();
                      },
                    ),
                  ),


                  const SizedBox(height: 12),
                  const Align(alignment: Alignment.center, child: Text("Or")),
                  const SizedBox(height: 12),
                  ContinueWithGoogleButton(
                    text: "Continue with Google",
                    onPressed: () {},
                  ),

                  const SizedBox(height: 24),
                  Align(
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Already have an account? ",
                          style: TextStyle(
                            fontSize: 12,
                            color: grayText,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Get.toNamed(AppRoutes.signinpage);
                          },
                          child: const Text(
                            "Sign in",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}