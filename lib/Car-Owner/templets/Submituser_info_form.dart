import 'package:brd/Car-Owner/templets/UserSignUp.dart';
import 'package:brd/GETX/GetxFunctions/UserGetxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubmituserInfoForm extends StatelessWidget {
  SubmituserInfoForm({super.key});

  Usergetxcontroller controller = Usergetxcontroller();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Obx(() {
            return Padding(padding: EdgeInsets.only(left: 10,),
            child: Text(
              controller.errorvalue.value,
              style: TextStyle(color: Colors.red),
            ),
            );
          }),
          Padding(
            padding: EdgeInsets.all(10),
            child: Center(
              child: TextFormField(
                controller: controller.valuecontroller,
                decoration: InputDecoration(
                  hintText: "Enter your email or phone number",
                  labelText: "email ot phone number",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintStyle: const TextStyle(color: Color(0xFF757575)),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  border: authOutlineInputBorder,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.orange),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: authOutlineInputBorder.copyWith(
                    borderSide: const BorderSide(color: Color(0xFFFF7643)),
                  ),
                ),
              ),
            ),
          ),
          Obx(() {
            return ElevatedButton(
              onPressed: () {
                controller.UserForgetPassword(controller.valuecontroller.text);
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
                  ? const CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    )
                  : const Text("Continue"),
            );
          }),
        ],
      ),
    );
  }
}
