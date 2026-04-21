import 'package:brd/Car-Owner/templets/UserSignUp.dart';
import 'package:brd/GETX/GetxFunctions/UserGetxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Getloginuserinfo extends StatelessWidget {
  const Getloginuserinfo({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller once per screen
    final Usergetxcontroller controller = Get.put(Usergetxcontroller());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Account Section",
          style: TextStyle(color: Color(0xFF757575)),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 16),

                // Header
                const Text(
                  "Account Info",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Please enter your email or phone number associated with your account",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF757575)),
                ),

                SizedBox(height: MediaQuery.of(context).size.height * 0.05),

                // Form
                ForgotPasswordForm(controller: controller),

                SizedBox(height: MediaQuery.of(context).size.height * 0.02),

                const NoAccountText(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Reusable outline border
const authOutlineInputBorder = OutlineInputBorder(
  borderSide: BorderSide(color: Color(0xFF757575)),
  borderRadius: BorderRadius.all(Radius.circular(100)),
);

// Form Widget
class ForgotPasswordForm extends StatelessWidget {
  final Usergetxcontroller controller;

  const ForgotPasswordForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          // Text Field with Obx for error
          Obx(
            () => TextFormField(
              controller: controller.userinfoController,
              onChanged: controller.changeInfoPromt,
              decoration: InputDecoration(
                hintText: "Enter your phone number or email",
                labelText: "Phone or Email",
                floatingLabelBehavior: FloatingLabelBehavior.always,
                hintStyle: const TextStyle(color: Color(0xFF757575)),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                border: authOutlineInputBorder,
                enabledBorder: authOutlineInputBorder,
                focusedBorder: authOutlineInputBorder.copyWith(
                  borderSide: const BorderSide(color: Color(0xFFFF7643)),
                ),
                errorText: controller.error.value.isEmpty
                    ? null
                    : controller.error.value,
              ),
            ),
          ),

          SizedBox(height: MediaQuery.of(context).size.height * 0.05),

          // Continue Button
          Obx(() {
            return ElevatedButton(
              onPressed: controller.isLoading.value ? null : () {
                String userinfo = controller.userinfoController.text.trim();

                if (userinfo.isEmpty) {
                  controller.error.value = "Please enter phone or email";
                  return;
                }

                controller.submitform(userinfo);
              },
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: const Color(0xFFFF7643),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
              ),
              child: controller.isLoading.value ? const CircularProgressIndicator(color: Colors.white,strokeWidth: 2,) :const Text("Continue"),
            );
          })
        ],
      ),
    );
  }
}

// No account section
class NoAccountText extends StatelessWidget {
  const NoAccountText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Don’t have an account? ",
          style: TextStyle(color: Color(0xFF757575)),
        ),
        GestureDetector(
          onTap: () {
            Get.to(Usersignup());
          },
          child: const Text(
            "Sign Up",
            style: TextStyle(color: Color(0xFFFF7643)),
          ),
        ),
      ],
    );
  }
}
