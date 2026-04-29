import 'dart:math';

import 'package:brd/Car-Owner/API-Handlers/API-Handlers.dart';
import 'package:brd/Car-Owner/templets/EmailSendOtp.dart';
import 'package:brd/Car-Owner/templets/GetLoginUserInfo.dart';
import 'package:brd/Car-Owner/templets/UserDashboard.dart';
import 'package:brd/Car-Owner/templets/UserMobileOTPVarification.dart';
import 'package:brd/Car-Owner/templets/UserSignIn.dart';
import 'package:brd/Car-Owner/templets/UserSignUp.dart';
import 'package:brd/GETX/OtherFunction/otherfuncion.dart';
import 'package:brd/admin-portion/Admin-templates/Admin_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart';
import 'dart:io';

import 'package:image_picker/image_picker.dart';

class Usergetxcontroller extends GetxController {
  final storage = FlutterSecureStorage();

  @override
  void onInit() {
    ever(isUserInfo, (value) {
      box.write('Isuserinfo', value);
    });

    ever(token, (value) {
      box.write('token', value);
    });

    userinfoController.addListener(() {
      box.write('username', userinfoController.text);
    });

    ever(useremail, (value) {
      box.write('useremail', value);
    });

    ever(token, (value) {
      box.write('access_token', value);
    });

    ever(userid, (val) => box.write('id', val));
    ever(fullName, (val) => box.write('fullName', val));
    ever(email, (val) => box.write('email', val));
    ever(phoneNumber, (val) => box.write('phoneNumber', val));
    ever(bio, (val) => box.write('bio', val));
    ever(profilePicture, (val) => box.write('profilePicture', val));

    //user order

    ever(location, (val) => box.write('location', val));
    ever(salary, (val) => box.write('salary', val));
    ever(experience, (val) => box.write('experience', val));
    ever(working_hours, (val) => box.write('working_hours', val));
    ever(contact_number, (val) => box.write('contact_number', val));
    ever(created_at, (val) => box.write('created_at', val));

    ever(IsDarkMode, (val) => box.write('isDarkMode', val));
    ever(currentIndex, (val) => box.write('currentIndex', val));

    ever(profileId, (val) => box.write('profile_id', profileId.value));

    ever(is_admin, (val) => box.write('is_admin', val));
    ever(is_staff, (val) => box.write('is_staff', val));
  }

  // <---------------------------------------------------------------------------- variable sectors  -------------------------------------------------------------------------------------->

  /// Password visibility
  RxBool isHidden = true.obs;

  /// Loading state
  RxBool isLoading = false.obs;

  // boolean states
  RxBool isUserInfo = false.obs; // for LoginPage

  //JWT_token
  RxString token = ''.obs;

  /// Error message
  RxString error = ''.obs;

  ///Getstorage
  final box = GetStorage();

  //useremail
  RxString useremail = ''.obs;

  void changestateHidden() {
    isHidden.value = !isHidden.value;
  }

  /// OTP Controllers
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  /// OTP Focus Nodes
  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

  /// Handle OTP typing
  void onchangeOtp(String value, int index) {
    if (value.isNotEmpty && index < 5) {
      focusNodes[index + 1].requestFocus();
    }

    if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }

    super.onInit();
  }

  //registration

  // <---------------------------------------------------------------------------- variable sectors  -------------------------------------------------------------------------------------->

  // <---------------------------------------------------------------------------- user information section  -------------------------------------------------------------------------------------->

  /// User info controller (email / phone)
  final TextEditingController userinfoController = TextEditingController();

  /// Validate user input
  void changeInfoPromt(String value) {
    if (value.isEmpty) {
      error.value = "Please fill up the field";
    } else {
      error.value = "";
    }
  }

  /// Submit form
  Future<void> submitform(String userinfo) async {
    if (userinfo.trim().isEmpty) {
      error.value = "Please enter phone or email";
      return;
    }

    try {
      isLoading.value = true;

      final Map<String, dynamic> user = await Apihandlers.getUserInfo(
        userinfo.trim(),
      );

      print("user is $user");

      Get.to(UserSignin(), arguments: user);
    } catch (e) {
      error.value = "user does not exist";

      Get.snackbar(
        "Error",
        error.value,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        dismissDirection: DismissDirection.horizontal,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Dispose controllers to prevent memory leaks
  @override
  void onClose() {
    userinfoController.dispose();

    for (var controller in otpControllers) {
      controller.dispose();
    }

    for (var node in focusNodes) {
      node.dispose();
    }

    super.onClose();
  }

  // <---------------------------------------------------------------------------- user information section  -------------------------------------------------------------------------------------->

  // <---------------------------------------------------------------------------- user login sector  -------------------------------------------------------------------------------------->

  //Login-user

  final passwordController = TextEditingController();
  RxBool is_staff = false.obs;
  RxBool is_admin = false.obs;

  Future<void> loginsubmit() async {
    String email = userinfoController.text.trim();
    String password = passwordController.text.trim();

    try {
      if (password.isEmpty) {
        error.value = "password field is required";
        return;
      }

      isLoading.value = true;

      final user = await Apihandlers.loginUserAPI(email, password);
      String accessToken = user['access_token'] ?? "";
      bool isStaff = user['is_staff'];
      bool isAdmin = user["is_admin"];

      is_staff.value = isStaff;
      is_admin.value = isAdmin;

      box.write('is_staff', is_staff.value);
      box.write('is_admin', is_admin.value);

      print(is_staff.value);
      print(is_admin.value);

      if (accessToken.isEmpty) {
        throw Exception("Invalid token");
      }

      // ✅ SINGLE SOURCE OF TRUTH
      token.value = accessToken;
      box.write('access_token', accessToken);
      fetchUserProfile(accessToken);

      passwordController.clear();

      print("Token after login: $accessToken");

      if (isAdmin || isStaff) {
        Get.off(() => AdminDashboard());
      } else {
        Get.offAll(Userdashboard());
      }
    } catch (e) {
      error.value = e.toString();
      Get.snackbar("Failed", error.value, backgroundColor: Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  // <---------------------------------------------------------------------------- loadtoken  -------------------------------------------------------------------------------------->
  void loadtoken() async {
    String? access_token = await storage.read(key: "access_token");

    if (token != null) {
      token.value = access_token ?? "";
      print('access toekn is  $token');
      box.write("token", access_token);
    }
  }

  // <---------------------------------------------------------------------------- logout sector  -------------------------------------------------------------------------------------->

  Future<void> logout() async {
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      token.value = "";
      await box.remove("access_token");
      IsDarkMode.value = false;
      await box.write("isDarkMode", false);

      await Future.delayed(const Duration(seconds: 1));

      Get.back(); // close loader
      Get.offAllNamed('/loginUserinfo');
    } catch (e) {
      Get.back();
      Get.snackbar("Error", e.toString());
    }
  }
  // <---------------------------------------------------------------------------- user Registration  -------------------------------------------------------------------------------------->

  RxInt id = 0.obs;
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController userpasswordController = TextEditingController();
  final TextEditingController confirmpasswordController =
      TextEditingController();

  RxString status = ''.obs;

  RxString fullnameError = ''.obs;
  RxString emailError = ''.obs;
  RxString phoneError = ''.obs;
  RxString passwordError = ''.obs;
  RxString confirmPasswordError = ''.obs;

  void fullnameValidation(String value) {
    if (value.isEmpty) {
      fullnameError.value = "fullname field is required";
    } else {
      fullnameError.value = '';
    }
  }

  void emailValidation(String value) {
    if (value.isEmpty) {
      emailError.value = "Email field is required";
    } else if (!GetUtils.isEmail(value)) {
      emailError.value = "Enter a valid email";
    } else {
      emailError.value = "";
    }
  }

  void phoneValidation(String value) {
    if (value.isEmpty) {
      phoneError.value = "Phone field is required";
    } else if (value.length < 11) {
      phoneError.value = "Enter a valid Phone number";
    } else {
      phoneError.value = "";
    }
  }

  void passwordValidation(String value) {
    if (value.isEmpty) {
      passwordError.value = "Confirm password is required";
    } else if (value.length < 8) {
      passwordError.value = "Password is short";
    } else {
      passwordError.value = "";
    }
  }

  void confirmPasswordValidation(String value) {
    if (value.isEmpty) {
      confirmPasswordError.value = "Confirm password is required";
    } else if (userpasswordController.text != confirmpasswordController.text) {
      confirmPasswordError.value = "Passwords do not match";
    } else {
      confirmPasswordError.value = "";
    }
  }

  bool isFormValid() {
    fullnameValidation(fullnameController.text);
    emailValidation(emailController.text);
    phoneValidation(phoneController.text);
    passwordValidation(userpasswordController.text);
    confirmPasswordValidation(confirmpasswordController.text);

    return fullnameError.value.isEmpty &&
        emailError.value.isEmpty &&
        phoneError.value.isEmpty &&
        passwordError.value.isEmpty &&
        confirmPasswordError.value.isEmpty;
  }

  void userRegistration() async {
    String fullName = fullnameController.text.trim();
    String email = emailController.text.trim();
    String phone_number = phoneController.text.trim();
    String password = userpasswordController.text.trim();

    try {
      if (isFormValid()) {
        isLoading.value = true;
        final user = await Apihandlers.userregistration(
          fullName,
          email,
          phone_number,
          password,
        );
        print(user);

        useremail.value = email;

        fullnameController.clear();
        emailController.clear();
        phoneController.clear();
        userpasswordController.clear();
        confirmpasswordController.clear();

        Get.to(
          Usermobileotpvarification(),
          arguments: {'phone_no': phone_number, 'email': email},
        );
      } else {
        Get.snackbar(
          "not ok ",
          "login fields not fileed",
          backgroundColor: Colors.red,
        );
      }
    } catch (e) {
      error.value = e.toString();
      Get.snackbar("failed", "user already exits", backgroundColor: Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  // <---------------------------------------------------------------------------- user Mobile-Varification  -------------------------------------------------------------------------------------->
  void mobileVarification(String phone) async {
    String otp = otpControllers.map((c) => c.text).join();

    try {
      isLoading.value = true;

      await Apihandlers.MobileVarificationApi(phone, otp);

      // navigate without arguments
      Get.to(() => Emailsendotp(), arguments: {'email': useremail.value});

      // clear OTP fields
      for (var controller in otpControllers) {
        controller.clear();
      }

      await Apihandlers.sendEmailOtp(useremail.value);
    } catch (e) {
      Get.snackbar("Failed", e.toString(), backgroundColor: Colors.red);
    } finally {
      isLoading.value = false;
    }
  }
  // <---------------------------------------------------------------------------- user Mobile-Varification -------------------------------------------------------------------------------------->

  // <---------------------------------------------------------------------------- user Mobile-resend code  -------------------------------------------------------------------------------------->
  RxString mobile = ''.obs;
  RxBool isOtpLoading = false.obs;

  void resendmobileotp() async {
    try {
      isOtpLoading.value = true;
      await Apihandlers.resendMobileVarification(mobile.value);
    } catch (e) {
      throw Exception("Failed to resend OTP");
    } finally {
      isOtpLoading.value = false;
    }
  }

  // <---------------------------------------------------------------------------- user Mobile-resend code  -------------------------------------------------------------------------------------->

  /// Email OTP Controllers
  final List<TextEditingController> EmailotpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  /// Email OTP Focus Nodes
  final List<FocusNode> EmailfocusNodes = List.generate(6, (_) => FocusNode());

  /// Email Handle OTP typing
  void onEmailchangeOtp(String value, int index) {
    if (value.isNotEmpty && index < 5) {
      EmailfocusNodes[index + 1].requestFocus();
    }

    if (value.isEmpty && index > 0) {
      EmailfocusNodes[index - 1].requestFocus();
    }
  }

  // <---------------------------------------------------------------------------- user User Email varification  -------------------------------------------------------------------------------------->

  void EmailVarification(String email) async {
    String otp = EmailotpControllers.map((c) => c.text).join();
    try {
      isLoading.value = true;
      final result = await Apihandlers.emailVarification(email, otp);
      if (result['message'] == "Email verified successfully") {
        String accessToken = result['access_token'] ?? "";
        print('accessToken is $accessToken');
        token.value = accessToken;
        box.write('access_token', accessToken);
        fetchUserProfile(token.value);
        Get.off(Userdashboard());
      } else {
        Get.snackbar("Failed", "Invalid OTP", backgroundColor: Colors.red);
      }
    } catch (e) {
      Get.snackbar("Error", "An error occurred");
    } finally {
      isLoading.value = false;
    }
  }

  // <---------------------------------------------------------------------------- user User Email varification  -------------------------------------------------------------------------------------->

  // <---------------------------------------------------------------------------- Fecth user profile  -------------------------------------------------------------------------------------->

  RxString profilePicture = ''.obs;
  RxString fullName = ''.obs;
  RxString email = ''.obs;
  RxString phoneNumber = ''.obs;
  RxString bio = ''.obs;
  RxInt userid = 0.obs;
  RxInt profileId = 0.obs;

void fetchUserProfile(String token) async {
  const String mediaURL = 'https://nonideologically-minuscular-hoyt.ngrok-free.dev';

  try {
    isLoading.value = true;
    if (token.isEmpty) return;

    final profile = await Apihandlers.fetchuserporfile(token);
    print('Fetched profile: $profile');

    if (profile.isEmpty) {
      profilePicture.value = "https://cdn-icons-png.flaticon.com/512/149/149071.png";
      return;
    }

   
    var rawId = profile['profile_id'];
    if (rawId is int) {
      profileId.value = rawId;
    } else {
      profileId.value = int.tryParse(rawId.toString()) ?? 0;
    }

    userid.value = profile['userid'] ?? 0;
    fullName.value = profile['fullName'] ?? '';
    email.value = profile['email'] ?? '';
    phoneNumber.value = profile['phone'] ?? '';
    bio.value = profile['bio'] ?? '';

   
    String image = profile['profilePicture'] ?? '';
    if (image.isNotEmpty) {
      profilePicture.value = image.startsWith('http') ? image : mediaURL + image;
    } else {
      profilePicture.value = "https://cdn-icons-png.flaticon.com/512/149/149071.png";
    }

    // ✅ LOCAL STORAGE SAVING
    box.write('profile_id', profileId.value);
    box.write('id', userid.value);
    box.write('fullName', fullName.value);
    box.write('email', email.value);
    box.write('phone', phoneNumber.value);
    box.write('bio', bio.value);
    box.write('profilePicture', profilePicture.value);

    print('User: ${fullName.value} loaded successfully.');

  } catch (e) {
    print("Controller Error: $e");
    Get.snackbar("Error", "An unexpected error occurred while loading profile");
  } finally {
    isLoading.value = false;
  }
}

  // <---------------------------------------------------------------------------- Fecth user profile  -------------------------------------------------------------------------------------->

  // <---------------------------------------------------------------------------- Fecth user orders  -------------------------------------------------------------------------------------->

  RxString location = ''.obs;
  RxString salary = ''.obs;
  RxString experience = ''.obs;
  RxString working_hours = ''.obs;
  RxString contact_number = ''.obs;
  RxString created_at = ''.obs;
  RxInt orderrid = 0.obs;

  void fetchUserOrder(String token) async {
    try {
      isLoading.value = true;
      final user = await Apihandlers.userApplication(token);

      orderrid.value = user['id'] ?? 0;
      location.value = user['location'] ?? '';
      salary.value = user['salary'];
      experience.value = user['experience'] ?? '';
      working_hours.value = user['working_hours'] ?? '';
      contact_number.value = user['contact_number'] ?? '';
      created_at.value = user['created_at'] ?? '';

      print('location: ${location.value}');
      print('salary: ${salary.value}');
      print('experience: ${experience.value}');
      print('working_hours: ${working_hours.value}');
      print('contact_number: ${contact_number.value}');
      print('created_at: ${created_at.value}');

      box.write('location', location.value);
      box.write('salary', salary.value);
      box.write('experience', experience.value);
      box.write('working_hours', working_hours.value);
      box.write('contact_number', contact_number.value);
      box.write('created_at', created_at.value);
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch user orders");
    } finally {
      isLoading.value = false;
    }
  }

  // <---------------------------------------------------------------------------- Fecth user orders  -------------------------------------------------------------------------------------->

  // <---------------------------------------------------------------------------- upload User Profile  -------------------------------------------------------------------------------------->

  RxBool profileloading = false.obs;

  TextEditingController bioController = TextEditingController();

  var profileImage = Rx<File?>(null);

  // sub function of uploadUserProfile

  void subfunction(String text) async {
    final picker = ImagePicker();
    XFile? pickedFile;

    if (text == 'chose from gallery') {
      pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 50,
      );
    } else if (text == 'take a photo') {
      pickedFile = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 50,
      );
    }

    if (pickedFile == null) return;

    final file = File(pickedFile.path);

    // optional check (not blocking upload)
    final length = await file.length();
    if (length > 2000000) {
      Get.snackbar(
        "Error",
        "File too large (still will upload after compression)",
      );
    }

    profileImage.value = file;
  }

  void uploadUserProfile(String bio) async {
    try {
      profileloading.value = true;

      String accessToken = box.read('access_token');
      print('token is $accessToken');

      // ❌ SAFETY CHECK (VERY IMPORTANT)
      if (profileImage.value == null) {
        Get.snackbar(
          'Error',
          'Please select an image first',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      bool success = await Apihandlers().uploadProfile(
        accessToken,
        bio,
        profileImage.value!, // now safe
      );

      if (success) {
        fetchUserProfile(accessToken);

        Get.snackbar(
          'Success',
          'Profile updated successfully',
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.off(() => Userdashboard());
        profileImage.value = null;
        bioController.clear();
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update profile',
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      profileloading.value = false;
    }
  }

  // <---------------------------------------------------------------------------- upload User Profile  -------------------------------------------------------------------------------------->

  // <---------------------------------------------------------------------------- darkmode system  -------------------------------------------------------------------------------------->
  RxBool IsDarkMode = false.obs;

  void changeState() {
    IsDarkMode.value = true;
    print('done');
    print(IsDarkMode.value);

    box.write('isDarkMode', IsDarkMode.value);
  }

  void Isnot_darkMode() {
    IsDarkMode.value = false;
    print('done');
    print(IsDarkMode.value);
    box.write('isDarkMode', IsDarkMode.value);
  }

  // <---------------------------------------------------------------------------- darkmode system  -------------------------------------------------------------------------------------->

  // <---------------------------------------------------------------------------- current index system  -------------------------------------------------------------------------------------->

  RxInt currentIndex = 0.obs;

  // <---------------------------------------------------------------------------- current index system  -------------------------------------------------------------------------------------->

  // <---------------------------------------------------------------------------- user upload application  -------------------------------------------------------------------------------------->

  TextEditingController locationcontroller = TextEditingController();
  TextEditingController salarycontroller = TextEditingController();
  TextEditingController experiencecontroller = TextEditingController();
  TextEditingController workingcontroller = TextEditingController();

  void UploadUserApplication() async {
    String accessToken = box.read('access_token');

    try {
      isLoading.value = true;
      final result = await Apihandlers().uploadUserApplication(
        location: locationcontroller.text.trim(),
        salary: salarycontroller.text.trim(),
        experience: experiencecontroller.text.trim(),
        workingHour: workingcontroller.text.trim(),
        token: accessToken,
      );
      print(result);
      Get.snackbar(
        "success",
        "uploaded successfully",
        backgroundColor: Colors.green,
      );
      Get.to(() => Userdashboard());
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update profile',
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  TextEditingController user_bio = TextEditingController();

  void UpdateUserProfile() async {
    String accessToken = box.read('access_token');

    print('profile is ${profileImage.value!}');
    print('bio is $bio');

    try {
      profileloading.value = true;

      if (profileImage.value == null) return;

      final result = await Apihandlers().updateuserProfile(
        profileImage.value!,
        user_bio.text,
        accessToken,
      );

      print(result);

      Get.snackbar(
        "success",
        "uploaded successfully",
        backgroundColor: Colors.green,
      );
      Get.to(() => Userdashboard());
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update profile',
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      profileloading.value = false;
    }
  }

  // <---------------------------------------------------------------------------- user upload application  -------------------------------------------------------------------------------------->

  // <---------------------------------------------------------------------------- user upload application  -------------------------------------------------------------------------------------->
  TextEditingController valuecontroller = TextEditingController();
  RxString errorvalue = ''.obs;

  void UserForgetPassword(String value) async {
    try {
      isLoading.value = true;
      final data = await Apihandlers().userForgetpassword(value);
      if (data['message'] == "otp send to email successfully") {
        Get.snackbar(
          "success",
          "otp send to email successfully",
          backgroundColor: Colors.green,
        );
        errorvalue.value = '';
      } else {
        errorvalue.value = data['message'];
      }
    } catch (e) {
    } finally {
      isLoading.value = false;
    }
  }
}
