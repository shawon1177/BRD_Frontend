import 'package:brd/GETX/GetxFunctions/UserGetxController.dart';
import 'package:brd/GETX/Routes/get_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize persistent storage.
  await GetStorage.init();

  // Create ONE global controller.
  Get.put(
    Usergetxcontroller(),
    permanent: true,
  );

  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Usergetxcontroller get controller =>
      Get.find<Usergetxcontroller>();

  final String appTitle = 'BRD';

  String getInitialRoute() {
    final GetStorage box = GetStorage();

    final String token =
        box.read('access_token') ?? '';

    final bool isAdmin =
        box.read('is_admin') ?? false;

    final bool isStaff =
        box.read('is_staff') ?? false;

    // No login token.
    if (token.isEmpty) {
      return '/loginUserinfo';
    }

    // Admin/staff.
    if (isAdmin || isStaff) {
      return '/admin-dashboard';
    }

    // Normal user.
    return '/user-dashboard';
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,

          title: appTitle,

          // ======================================================
          // LIGHT THEME
          // ======================================================

          theme: ThemeData(
            brightness: Brightness.light,
            useMaterial3: true,

            scaffoldBackgroundColor:
                const Color(0xFFF7F7F9),

            primaryColor:
                const Color(0xFF800000),

            colorScheme:
                ColorScheme.fromSeed(
              seedColor:
                  const Color(0xFF800000),
              brightness:
                  Brightness.light,
            ),

            appBarTheme:
                const AppBarTheme(
              backgroundColor:
                  Color(0xFF800000),
              foregroundColor:
                  Colors.white,
              elevation: 0,
              centerTitle: true,
            ),

            cardColor: Colors.white,

            navigationBarTheme:
                const NavigationBarThemeData(
              backgroundColor:
                  Colors.white,
            ),

            listTileTheme:
                const ListTileThemeData(
              tileColor: Colors.white,
            ),
          ),

          // ======================================================
          // DARK THEME
          // ======================================================

          darkTheme: ThemeData(
            brightness: Brightness.dark,
            useMaterial3: true,

            scaffoldBackgroundColor:
                const Color(0xFF121212),

            primaryColor:
                const Color(0xFF800000),

            colorScheme:
                ColorScheme.fromSeed(
              seedColor:
                  const Color(0xFF800000),
              brightness:
                  Brightness.dark,
            ),

            appBarTheme:
                const AppBarTheme(
              backgroundColor:
                  Color(0xFF5C0000),
              foregroundColor:
                  Colors.white,
              elevation: 0,
              centerTitle: true,
            ),

            cardColor:
                const Color(0xFF1E1E1E),

            navigationBarTheme:
                const NavigationBarThemeData(
              backgroundColor:
                  Color(0xFF1A1A1A),
            ),

            listTileTheme:
                const ListTileThemeData(
              tileColor:
                  Color(0xFF1E1E1E),
            ),
          ),

          // ======================================================
          // GLOBAL THEME MODE
          // ======================================================

          themeMode:
              controller.IsDarkMode.value
                  ? ThemeMode.dark
                  : ThemeMode.light,

          // ======================================================
          // ROUTING
          // ======================================================

          initialRoute:
              getInitialRoute(),

          getPages:
              Routes.routes,
        );
      },
    );
  }
}