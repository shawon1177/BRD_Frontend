import 'package:brd/Car-Owner/templets/GetLoginUserInfo.dart';
import 'package:brd/Car-Owner/templets/UserMobileOTPVarification.dart';
import 'package:brd/GETX/GetxFunctions/UserGetxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Usersignup extends StatelessWidget {
  const Usersignup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF7643),
        elevation: 4,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 16),

                const Text(
                  "Signup",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Signup by filling the provided details\nand continue",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF757575)),
                ),

                SizedBox(height: MediaQuery.of(context).size.height * 0.05),

                SignUpForm(),

                const SizedBox(height: 20),

                const AlreadyAccountText(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

const authOutlineInputBorder = OutlineInputBorder(
  borderSide: BorderSide(color: Color(0xFF757575)),
  borderRadius: BorderRadius.all(Radius.circular(12)),
);

class SignUpForm extends StatelessWidget {
  SignUpForm({super.key});

  final Usergetxcontroller controller = Get.find();

  final RxBool isPasswordHidden = true.obs;
  final RxBool isConfirmHidden = true.obs;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF7643), width: 1.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [

          /// FULLNAME
          TextFormField(
            controller: controller.fullnameController,
            onChanged: controller.fullnameValidation,
            decoration: InputDecoration(
              labelText: "Name",
              hintText: "Enter your Fullname",
              floatingLabelBehavior: FloatingLabelBehavior.always,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              border: authOutlineInputBorder,
              enabledBorder: authOutlineInputBorder,
              focusedBorder: authOutlineInputBorder.copyWith(
                borderSide: const BorderSide(color: Color(0xFFFF7643)),
              ),
            ),
          ),

          const SizedBox(height: 5),

          Obx(() => Text(
                controller.fullnameError.value,
                style: const TextStyle(color: Colors.red),
              )),

          const SizedBox(height: 16),

          /// EMAIL
          TextFormField(
            controller: controller.emailController,
            onChanged: controller.emailValidation,
            decoration: InputDecoration(
              labelText: "Email",
              hintText: "Enter your email",
              floatingLabelBehavior: FloatingLabelBehavior.always,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              border: authOutlineInputBorder,
              enabledBorder: authOutlineInputBorder,
              focusedBorder: authOutlineInputBorder.copyWith(
                borderSide: const BorderSide(color: Color(0xFFFF7643)),
              ),
            ),
          ),

          const SizedBox(height: 5),

          Obx(() => Text(
                controller.emailError.value,
                style: const TextStyle(color: Colors.red),
              )),

          const SizedBox(height: 16),

          /// PHONE
          TextFormField(
            controller: controller.phoneController,
            onChanged: controller.phoneValidation,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              labelText: "Phone Number",
              hintText: "Enter your phone number",
              floatingLabelBehavior: FloatingLabelBehavior.always,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              border: authOutlineInputBorder,
              enabledBorder: authOutlineInputBorder,
              focusedBorder: authOutlineInputBorder.copyWith(
                borderSide: const BorderSide(color: Color(0xFFFF7643)),
              ),
            ),
          ),

          const SizedBox(height: 5),

          Obx(() => Text(
                controller.phoneError.value,
                style: const TextStyle(color: Colors.red),
              )),

          const SizedBox(height: 16),

          /// PASSWORD
          Obx(() {
            return TextFormField(
              controller: controller.userpasswordController,
              onChanged: controller.passwordValidation,
              obscureText: isPasswordHidden.value,
              decoration: InputDecoration(
                labelText: "Password",
                hintText: "Enter your password",
                floatingLabelBehavior: FloatingLabelBehavior.always,
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordHidden.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    isPasswordHidden.value = !isPasswordHidden.value;
                  },
                ),
                border: authOutlineInputBorder,
                enabledBorder: authOutlineInputBorder,
                focusedBorder: authOutlineInputBorder.copyWith(
                  borderSide: const BorderSide(color: Color(0xFFFF7643)),
                ),
              ),
            );
          }),

          const SizedBox(height: 5),

          Obx(() => Text(
                controller.passwordError.value,
                style: const TextStyle(color: Colors.red),
              )),

          const SizedBox(height: 16),

          /// CONFIRM PASSWORD
          Obx(() {
            return TextFormField(
              controller: controller.confirmpasswordController,
              onChanged: controller.confirmPasswordValidation,
              obscureText: isConfirmHidden.value,
              decoration: InputDecoration(
                labelText: "Confirm Password",
                hintText: "Confirm your password",
                floatingLabelBehavior: FloatingLabelBehavior.always,
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                suffixIcon: IconButton(
                  icon: Icon(
                    isConfirmHidden.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    isConfirmHidden.value = !isConfirmHidden.value;
                  },
                ),
                border: authOutlineInputBorder,
                enabledBorder: authOutlineInputBorder,
                focusedBorder: authOutlineInputBorder.copyWith(
                  borderSide: const BorderSide(color: Color(0xFFFF7643)),
                ),
              ),
            );
          }),

          const SizedBox(height: 5),

          Obx(() => Text(
                controller.confirmPasswordError.value,
                style: const TextStyle(color: Colors.red),
              )),

          const SizedBox(height: 20),

          /// SIGNUP BUTTON
          Obx(() {
            return ElevatedButton(
              onPressed: controller.isLoading.value
                  ? null
                  : () {
                      controller.userRegistration();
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
              child: controller.isLoading.value
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Signup"),
            );
          }),
        ],
      ),
    );
  }
}

class AlreadyAccountText extends StatelessWidget {
  const AlreadyAccountText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Already have an account? ",
          style: TextStyle(color: Color(0xFF757575)),
        ),
        GestureDetector(
          onTap: () {
            Get.to(Usermobileotpvarification());
          },
          child: const Text(
            "Sign In",
            style: TextStyle(
              color: Color(0xFFFF7643),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}