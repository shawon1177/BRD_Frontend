import 'package:brd/Car-Owner/templets/AccountView.dart';
import 'package:brd/Car-Owner/templets/ApplicationPage.dart';
import 'package:brd/Car-Owner/templets/EmailSendOtp.dart';
import 'package:brd/Car-Owner/templets/GetLoginUserInfo.dart';
import 'package:brd/Car-Owner/templets/SetNewPassword.dart';
import 'package:brd/Car-Owner/templets/SubmitOTPForgetpassword.dart';
import 'package:brd/Car-Owner/templets/Submituser_info_form.dart'
    as submituserinfoform;
import 'package:brd/Car-Owner/templets/UserAccountPage.dart';
import 'package:brd/Car-Owner/templets/UserDashboard.dart';
import 'package:brd/Car-Owner/templets/UserForgetpassword.dart';
import 'package:brd/Car-Owner/templets/UserMobileOTPVarification.dart';
import 'package:brd/Car-Owner/templets/UserProfile.dart';
import 'package:brd/Car-Owner/templets/UserSignIn.dart';

// IMPORTANT:
// UserSignUp.dart has a Usersignup class.
// Alias it to avoid conflict with Submituser_info_form.dart.
import 'package:brd/Car-Owner/templets/UserSignUp.dart'
    as signup;

import 'package:brd/Driver/DriverEmailVarification.dart';
import 'package:brd/Driver/DriverFinalVarificationPart.dart';
import 'package:brd/Driver/DriverRegistration.dart';

import 'package:brd/admin-portion/Admin-templates/Admin_dashboard.dart';
import 'package:brd/admin-portion/Admin-templates/DriverApplicationView.dart';
import 'package:brd/admin-portion/Admin-templates/Driverlist.dart';
import 'package:brd/admin-portion/Admin-templates/RealDriverList.dart';
import 'package:brd/admin-portion/Admin-templates/UserList.dart';

import 'package:brd/flutter_storage/auth_middleware.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Routers {
  static const SIGNIN = '/login';
  static const SIGNUP = '/register';

  static const MOBILEOTP = '/mobile-otp';
  static const EMAILOTP = '/email-otp';

  static const LOGIN_USER_INFO = '/loginUserinfo';

  static const FORGETPASS = '/forget-password';
  static const SUBMITOTP = '/submit-otp';
  static const SETPASSWORD = '/set-password';

  static const USERDASHBOARD = '/user-dashboard';
  static const USERPROFILE = '/user-profile';
  static const USERACCOUNT = '/user-account';

  static const ACCOUNT_VIEW = '/account-view';
  static const APPLICATION_PAGE = '/application-page';

  static const USER_INFO_SUBMISSION =
      '/user_info_submission';

  static const DRIVER_EMAIL_VERIFICATION =
      '/driver_email_verification';

  // ============================================================
  // ADMIN ROUTES
  // ============================================================

  static const ADMIN_DASHBOARD =
      '/admin-dashboard';

  static const USERLIST_VIEW =
      '/userlist';

  static const DRIVERLSIT_VIEW =
      '/driverlist';

  static const DRIVERAPPLICATIONLSIT_VIEW =
      '/driver_application_profile_list';

  static const DRIVER_LIST =
      '/driver_list';

  // ============================================================
  // DRIVER ROUTES
  // ============================================================

  static const DRIVER_REGISTRATION =
      '/driver-registration';

  static const DRIVER_FINAL_VERIFICATION =
      '/driver-final-verification';
}

class Routes {
  static final routes = [

    // ==========================================================
    // USER AUTHENTICATION
    // ==========================================================

    GetPage(
      name: Routers.SIGNIN,
      page: () => const UserSignin(),
    ),

    // IMPORTANT:
    // Explicitly use Usersignup from UserSignUp.dart
    GetPage(
      name: Routers.SIGNUP,
      page: () => signup.Usersignup(),
    ),

    GetPage(
      name: Routers.MOBILEOTP,
      page: () => Usermobileotpvarification(),
    ),

    GetPage(
      name: Routers.LOGIN_USER_INFO,
      page: () => Getloginuserinfo(),
    ),

    GetPage(
      name: Routers.EMAILOTP,
      page: () => Emailsendotp(),
    ),

    GetPage(
      name: Routers.FORGETPASS,
      page: () => Userforgetpassword(),
    ),

    GetPage(
      name: Routers.SUBMITOTP,
      page: () => Submitotpforgetpassword(),
    ),

    GetPage(
      name: Routers.SETPASSWORD,
      page: () => Setnewpassword(),
    ),

    // ==========================================================
    // ADMIN
    // ==========================================================

    GetPage(
      name: Routers.ACCOUNT_VIEW,
      page: () => Accountview(),
    ),

    GetPage(
      name: Routers.APPLICATION_PAGE,
      page: () => Applicationpage(),
    ),

    GetPage(
      name: Routers.USERLIST_VIEW,
      page: () => Userlist(),
    ),

    GetPage(
      name: Routers.DRIVERLSIT_VIEW,
      page: () => Driverlist(),
    ),

    GetPage(
      name: Routers.DRIVERAPPLICATIONLSIT_VIEW,
      page: () => Driverapplicationview(),
    ),

    GetPage(
      name: Routers.DRIVER_LIST,
      page: () => Realdriverlist(),
    ),

    // ==========================================================
    // USER PROTECTED ROUTES
    // ==========================================================

    GetPage(
      name: Routers.USERACCOUNT,
      page: () => Useraccountpage(),
      middlewares: [
        AuthMiddleware(),
      ],
    ),

    GetPage(
      name: Routers.USERDASHBOARD,
      page: () => Userdashboard(),
      middlewares: [
        AuthMiddleware(),
      ],
    ),

    GetPage(
      name: Routers.USERPROFILE,
      page: () => Userprofile(),
      middlewares: [
        AuthMiddleware(),
      ],
    ),

    GetPage(
      name: Routers.USER_INFO_SUBMISSION,
      page: () => submituserinfoform.Usersignup(),
    ),

    // ==========================================================
    // ADMIN DASHBOARD
    // ==========================================================

    GetPage(
      name: Routers.ADMIN_DASHBOARD,
      page: () => AdminDashboard(),
    ),

    // ==========================================================
    // DRIVER
    // ==========================================================

    GetPage(
      name: Routers.DRIVER_REGISTRATION,
      page: () => Driverregistration(),
    ),

    GetPage(
      name: Routers.DRIVER_EMAIL_VERIFICATION,
      page: () => Driveremailvarification(),
    ),

    GetPage(
      name: Routers.DRIVER_FINAL_VERIFICATION,
      page: () => DriverFinalVerificationPart(),
    ),
  ];
}