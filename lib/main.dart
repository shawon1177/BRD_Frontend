import 'package:brd/GETX/GetxFunctions/UserGetxController.dart';
import 'package:brd/GETX/Routes/get_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  Get.put(Usergetxcontroller(), permanent: true);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final controller = Get.find<Usergetxcontroller>();
  final box = GetStorage();

String getInitialRoute() {
  String token = box.read('access_token') ?? '';
  bool isAdmin = box.read('is_admin') ?? false;
  bool isStaff = box.read('is_staff') ?? false;

  // 1. If there is no token, always go to login
  if (token.isEmpty) {
    return '/loginUserinfo';
  }

  // 2. If they have a token and are EITHER Admin or Staff, go to Admin Dashboard
  if (isAdmin || isStaff) {
    return '/admin-dashboard';
  } 
  
  // 3. Otherwise, they are a regular user
  return '/user-dashboard';
}

  @override
  Widget build(BuildContext context) {
    controller.IsDarkMode.value = box.read('isDarkMode') ?? false;
    return Obx(() {
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'BRD',

        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),

        themeMode: controller.IsDarkMode.value
            ? ThemeMode.dark
            : ThemeMode.light,

        initialRoute: getInitialRoute(),
        getPages:Routes.routes
      );
    });
  }
}
