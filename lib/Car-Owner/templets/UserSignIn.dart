import 'package:brd/Car-Owner/templets/EmailSendOtp.dart';
import 'package:brd/Car-Owner/templets/GetLoginUserInfo.dart';
import 'package:brd/Car-Owner/templets/SetNewPassword.dart';
import 'package:brd/Car-Owner/templets/SubmitOTPForgetpassword.dart';
import 'package:brd/Car-Owner/templets/UserDashboard.dart';
import 'package:brd/Car-Owner/templets/UserForgetpassword.dart';
import 'package:brd/Car-Owner/templets/UserMobileOTPVarification.dart';
import 'package:brd/Car-Owner/templets/UserProfile.dart';
import 'package:brd/Car-Owner/templets/UserSignUp.dart';
import 'package:brd/GETX/GetxFunctions/UserGetxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserSignin extends StatelessWidget {
  const UserSignin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: const Color(0xFFFF7643), elevation: 4,leading: IconButton(
          onPressed: () {
            Get.offAll(Getloginuserinfo());
          },
          icon: Icon(Icons.arrow_back),
        ),),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 16),
              const Text(
                "Login",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Signin with your email and password\nand continue",
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF757575)),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.05),

              // Login form
              const SignInForm(),

              SizedBox(height: MediaQuery.of(context).size.height * 0.02),

              // Forget password link
              const AccountText(),

              SizedBox(height: MediaQuery.of(context).size.height * 0.02),

              // Sign up link
              const NoAccountText(),

              // Optional debug / extra navigation buttons (can remove in production)
              SizedBox(height: MediaQuery.of(context).size.height * 0.02),
              const MainText(),
              const MobileOtpText(),
              const EmailOtpText(),
              const ForgetOtpText(),
              const SetPassText(),
              forgetpass(),
              Homepage(),
              Profile(),
            ],
          ),
        ),
      ),
    );
  }
}

const authOutlineInputBorder = OutlineInputBorder(
  borderSide: BorderSide(color: Color(0xFF757575)),
  borderRadius: BorderRadius.all(Radius.circular(100)),
);

class SignInForm extends StatelessWidget {
  const SignInForm({super.key});

  @override
  Widget build(BuildContext context) {
    final Usergetxcontroller controller = Get.put(Usergetxcontroller());

    final args = Get.arguments ?? {};
    String username = args['username'] ?? "";
    String email = args['email'] ?? "";

    controller.userinfoController.text = email;

    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Form(
        child: Column(
          children: [
            // Email / Phone Field
            TextFormField(
              controller: controller.userinfoController,
              textInputAction: TextInputAction.next,
              onChanged: controller.changeInfoPromt,
              decoration: InputDecoration(
                hintText: email.isNotEmpty ? email : "",
                labelText: "Email",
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
              ),
            ),
            const SizedBox(height: 24),

            // Password Field
            Obx(() {
              return TextFormField(
                controller: controller.passwordController,
                obscureText: controller.isHidden.value,
                decoration: InputDecoration(
                  hintText: "Enter your password",
                  labelText: "Password",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintStyle: const TextStyle(color: Color(0xFF757575)),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isHidden.value
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: controller.changestateHidden,
                  ),
                  border: authOutlineInputBorder,
                  enabledBorder: authOutlineInputBorder,
                  focusedBorder: authOutlineInputBorder.copyWith(
                    borderSide: const BorderSide(color: Color(0xFFFF7643)),
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),

            // Continue Button
            Obx(
              () => ElevatedButton(
                onPressed: controller.isLoading.value
                    ? null
                    : () async {
                        await controller.loginsubmit();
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
                    : const Text("Continue"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Forgot Password
class AccountText extends StatelessWidget {
  const AccountText({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(Usermobileotpvarification());
      },
      child: const Text(
        "Forget Password?",
        style: TextStyle(color: Color(0xFFFF7643)),
      ),
    );
  }
}

// No Account / Sign up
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

// Extra navigation buttons (optional)
class MainText extends StatelessWidget {
  const MainText({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(Getloginuserinfo());
      },
      child: const Text(
        "Get User Info?",
        style: TextStyle(color: Color(0xFFFF7643)),
      ),
    );
  }
}

class MobileOtpText extends StatelessWidget {
  const MobileOtpText({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(Usermobileotpvarification());
      },
      child: const Text(
        "Mobile OTP verification?",
        style: TextStyle(color: Color(0xFFFF7643)),
      ),
    );
  }
}

class EmailOtpText extends StatelessWidget {
  const EmailOtpText({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(Emailsendotp());
      },
      child: const Text(
        "Email OTP verification?",
        style: TextStyle(color: Color(0xFFFF7643)),
      ),
    );
  }
}

class ForgetOtpText extends StatelessWidget {
  const ForgetOtpText({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(Submitotpforgetpassword());
      },
      child: const Text(
        "Submit forget-password OTP?",
        style: TextStyle(color: Color(0xFFFF7643)),
      ),
    );
  }
}

class SetPassText extends StatelessWidget {
  const SetPassText({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(Setnewpassword());
      },
      child: const Text(
        "Set Password?",
        style: TextStyle(color: Color(0xFFFF7643)),
      ),
    );
  }
}

class forgetpass extends StatelessWidget {
  forgetpass({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(Userforgetpassword());
      },
      child: const Text(
        "Forget Password?",
        style: TextStyle(color: Color(0xFFFF7643)),
      ),
    );
  }
}

class Homepage extends StatelessWidget {
  Homepage({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(Userdashboard());
      },
      child: const Text(
        "Dashboard?",
        style: TextStyle(color: Color(0xFFFF7643)),
      ),
    );
  }
}

class Profile extends StatelessWidget {
  Profile({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(Userprofile());
      },
      child: const Text("Profile?", style: TextStyle(color: Color(0xFFFF7643))),
    );
  }
}
