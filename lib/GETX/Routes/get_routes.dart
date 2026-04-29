import 'package:brd/Car-Owner/templets/AccountView.dart';
import 'package:brd/Car-Owner/templets/ApplicationPage.dart';
import 'package:brd/Car-Owner/templets/EmailSendOtp.dart';
import 'package:brd/Car-Owner/templets/GetLoginUserInfo.dart';
import 'package:brd/Car-Owner/templets/SetNewPassword.dart';
import 'package:brd/Car-Owner/templets/SubmitOTPForgetpassword.dart';
import 'package:brd/Car-Owner/templets/Submituser_info_form.dart';
import 'package:brd/Car-Owner/templets/UserAccountPage.dart';
import 'package:brd/Car-Owner/templets/UserDashboard.dart';
import 'package:brd/Car-Owner/templets/UserForgetpassword.dart';
import 'package:brd/Car-Owner/templets/UserMobileOTPVarification.dart';
import 'package:brd/Car-Owner/templets/UserProfile.dart';
import 'package:brd/Car-Owner/templets/UserSignIn.dart';
import 'package:brd/Car-Owner/templets/UserSignUp.dart';
import 'package:brd/admin-portion/Admin-templates/Admin_dashboard.dart';
import 'package:brd/flutter_storage/auth_middleware.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class Routers {
  static const SIGNIN = '/login';
  static const SIGNUP = '/register';
  static const MOBILEOTP = '/mobile-otp';
  static const EMAILOTP = '/email-otp';
  static const LOGIN_USER_INFO = '/loginUserinfo';
  static const FORGETPASS = '/forget-password';
  static const SUBMITOTP = '/submit-otp';
  static const SETPASSWORD = '/set-password';
  static const USERDASHBOARD = "/user-dashboard";
  static const USERPROFILE = "/user-profile";
  static const USERACCOUNT = "/user-account";
  static const ACCOUNT_VIEW = "/account-view";
  static const APPLICATION_PAGE = "/application-page";
  static const USER_INFO_SUBMISSION = '/user_info_submission';
  static const ADMIN_DASHBOARD = '/admin-dashboard';
}

class Routes {
  static final routes = [
    GetPage(name: Routers.SIGNIN, page: () => UserSignin()),
    GetPage(name: Routers.SIGNUP, page: () => Usersignup()),
    GetPage(name: Routers.MOBILEOTP, page: () => Usermobileotpvarification()),
    GetPage(name: Routers.LOGIN_USER_INFO, page: () => Getloginuserinfo()),
    GetPage(name: Routers.EMAILOTP, page: () => Emailsendotp()),
    GetPage(name: Routers.FORGETPASS, page: () => Userforgetpassword()),
    GetPage(name: Routers.SUBMITOTP, page: () => Submitotpforgetpassword()),
    GetPage(name: Routers.SETPASSWORD, page: () => Setnewpassword()),

    GetPage(name: Routers.ACCOUNT_VIEW, page: () => Accountview()),
    GetPage(name: Routers.APPLICATION_PAGE, page: () => Applicationpage()),

    GetPage(
      name: Routers.USERACCOUNT,
      page: () => Useraccountpage(),
      middlewares: [AuthMiddleware()],
    ),

    /// 🔐 Protected Routes
    GetPage(
      name: Routers.USERDASHBOARD,
      page: () => Userdashboard(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routers.USERPROFILE,
      page: () => Userprofile(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(name: Routers.USER_INFO_SUBMISSION, page: ()=> SubmituserInfoForm()),

    GetPage(name: Routers.ADMIN_DASHBOARD, page: ()=>AdminDashboard())
  ];


}
