import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:brd/GETX/GetxFunctions/UserGetxController.dart';

class Usermobileotpvarification extends StatelessWidget {
  Usermobileotpvarification({super.key});

  final Usergetxcontroller signingetxcontroller = Get.put(Usergetxcontroller());

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> args = Get.arguments ?? {};
    final String phone_no = args['phone_no'] ?? '';
    final String email = args['email'] ?? '';

    // Set email once
    signingetxcontroller.useremail.value = email;

    // Set mobile once
    signingetxcontroller.mobile.value = phone_no;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "OTP Verification $email",
          style: TextStyle(color: Color(0xFF757575)),
        ),
      ),
      body: Stack(
        children: [
          // 🔹 MAIN UI
          SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      const Text(
                        "OTP Verification",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "We sent your code to +088 $phone_no\nThis code will expire in 00:30",
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Color(0xFF757575)),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.1,
                      ),

                      // 🔹 OTP FORM
                      OtpForm(),

                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.2,
                      ),

                      // 🔹 RESEND BUTTON
                      TextButton(
                        onPressed: () {
                          signingetxcontroller.resendmobileotp();
                        },
                        child: const Text(
                          "Resend OTP Code",
                          style: TextStyle(color: Color(0xFF757575)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 🔥 FULL SCREEN LOADER
          Obx(() {
            return signingetxcontroller.isOtpLoading.value
                ? Container(
                    color: Colors.black.withOpacity(0.3),
                    child: const Center(child: CircularProgressIndicator()),
                  )
                : const SizedBox();
          }),
        ],
      ),
    );
  }
}

const authOutlineInputBorder = OutlineInputBorder(
  borderSide: BorderSide(color: Color(0xFF757575)),
  borderRadius: BorderRadius.all(Radius.circular(12)),
);

class OtpForm extends StatelessWidget {
  OtpForm({super.key});

  final Usergetxcontroller signingetxcontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> args = Get.arguments ?? {};
    final String phone_no = args['phone_no'] ?? '';
   
   

    return Form(
      child: Column(
        children: [
          // 🔹 OTP BOXES
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(6, (index) {
              return SizedBox(
                height: 50,
                width: 50,
                child: TextFormField(
                  controller: signingetxcontroller.otpControllers[index],
                  focusNode: signingetxcontroller.focusNodes[index],
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  onChanged: (value) =>
                      signingetxcontroller.onchangeOtp(value, index),
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(1),
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  style: Theme.of(context).textTheme.titleLarge,
                  decoration: InputDecoration(
                    hintText: "0",
                    hintStyle: const TextStyle(color: Color(0xFF757575)),
                    border: authOutlineInputBorder,
                    enabledBorder: authOutlineInputBorder,
                    focusedBorder: authOutlineInputBorder.copyWith(
                      borderSide: const BorderSide(color: Color(0xFFFF7643)),
                    ),
                  ),
                ),
              );
            }),
          ),

          const SizedBox(height: 24),

          // 🔹 CONTINUE BUTTON WITH LOADER
          Obx(
            () => ElevatedButton(
              onPressed: signingetxcontroller.isLoading.value
                  ? null
                  : () {
                      signingetxcontroller.mobileVarification(phone_no);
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
              child: signingetxcontroller.isLoading.value
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text("Continue"),
            ),
          ),
        ],
      ),
    );
  }
}
