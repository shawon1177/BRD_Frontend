import 'package:brd/Car-Owner/templets/UserAccountPage.dart';
import 'package:brd/Car-Owner/templets/UserProfile.dart';
import 'package:brd/GETX/GetxFunctions/UserGetxController.dart';
import 'package:brd/admin-portion/Admin-templates/UserList.dart';
import 'package:brd/admin-portion/AdmingetXcontroller/AdmingetxController.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

const Color maroon = Color(0xFF800000);
const Color darkMaroon = Color(0xFF5C0000);
const Color lightMaroon = Color(0xFFF8EAEA);
const Color pageBackground = Color(0xFFF7F7F9);
const Color textDark = Color(0xFF1A1A1A);
const Color textGrey = Color(0xFF6B7280);
const Color borderColor = Color(0xFFE5E7EB);

class AdminDashboard extends StatelessWidget {
  AdminDashboard({super.key});

  final Usergetxcontroller controller = Get.find<Usergetxcontroller>();

  final List<Widget> pages = [
    const HomeScreen(),
    Userprofile(),
    Useraccountpage(),
  ];

  @override
  Widget build(BuildContext context) {
    final storedIndex = controller.box.read('currentIndex') ?? 0;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.currentIndex.value != storedIndex) {
        controller.currentIndex.value = storedIndex;
      }
    });

    return Scaffold(
      backgroundColor: pageBackground,
      body: Obx(
        () => pages[controller.currentIndex.value],
      ),
      bottomNavigationBar: CustomNavBar(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBackground,
      body: SafeArea(
        child: Column(
          children: [
            const _AdminAppHeader(),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    HomeHeader(),

                    SizedBox(height: 28),

                    Text(
                      "Dashboard Services",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),

                    SizedBox(height: 6),

                    Text(
                      "Manage users, drivers, requests and system services.",
                      style: TextStyle(
                        fontSize: 13,
                        color: textGrey,
                      ),
                    ),

                    SizedBox(height: 20),

                    Categories(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminAppHeader extends StatelessWidget {
  const _AdminAppHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      decoration: const BoxDecoration(
        color: maroon,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(28),
        ),
      ),
      child: const Row(
        children: [
          _HeaderLogo(),

          SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "BRD Admin Panel",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  "Management Dashboard",
                  style: TextStyle(
                    color: Color(0xFFEFCACA),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          Icon(
            Icons.admin_panel_settings_outlined,
            color: Colors.white,
            size: 30,
          ),
        ],
      ),
    );
  }
}

class _HeaderLogo extends StatelessWidget {
  const _HeaderLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Icon(
        Icons.directions_car_filled_outlined,
        color: maroon,
        size: 28,
      ),
    );
  }
}

class CustomNavBar extends StatelessWidget {
  CustomNavBar({super.key});

  final Usergetxcontroller controller = Get.find<Usergetxcontroller>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: const Border(
            top: BorderSide(
              color: borderColor,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: NavigationBar(
          height: 70,
          elevation: 0,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          indicatorColor: lightMaroon,
          selectedIndex: controller.currentIndex.value,
          onDestinationSelected: (int index) {
            controller.currentIndex.value = index;
            controller.box.write('currentIndex', index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: "Home",
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: "Profile",
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: "Settings",
            ),
          ],
        ),
      ),
    );
  }
}

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<Usergetxcontroller>();

    final storedImage = controller.box.read('profilePicture') ?? '';

    if (controller.profilePicture.value != storedImage) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.profilePicture.value = storedImage;
      });
    }

    return Row(
      children: [
        const Expanded(
          child: SearchField(),
        ),

        const SizedBox(width: 12),

        Obx(
          () {
            final img = controller.profilePicture.value;

            return GestureDetector(
              onTap: () {
                Get.to(() => Userprofile());
              },
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: maroon,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: maroon.withOpacity(0.18),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 23,
                  backgroundColor: Colors.white,
                  backgroundImage:
                      img.isNotEmpty ? NetworkImage(img) : null,
                  child: img.isEmpty
                      ? const Icon(
                          Icons.person,
                          color: maroon,
                          size: 26,
                        )
                      : null,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: borderColor,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Row(
        children: [
          Icon(
            Icons.search,
            color: maroon,
            size: 23,
          ),
          SizedBox(width: 10),
          Text(
            "Search",
            style: TextStyle(
              color: textGrey,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class IconBtnWithCounter extends StatelessWidget {
  const IconBtnWithCounter({
    Key? key,
    required this.svgSrc,
    this.numOfitem = 0,
    required this.press,
  }) : super(key: key);

  final String svgSrc;
  final int numOfitem;
  final GestureTapCallback press;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: press,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: borderColor,
              ),
            ),
            child: SvgPicture.string(svgSrc),
          ),
          if (numOfitem != 0)
            Positioned(
              top: -4,
              right: -2,
              child: Container(
                height: 18,
                width: 18,
                decoration: const BoxDecoration(
                  color: maroon,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    "$numOfitem",
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    final admingetxcontroller = Get.put(Admingetxcontroller());

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      childAspectRatio: 1.45,
      children: [
        CategoryCard(
          icon: flashIcon,
          text: "Flash Deal",
          subtitle: "Manage deals",
          press: () {},
        ),

        CategoryCard(
          icon: billIcon,
          text: "Bill",
          subtitle: "Billing service",
          press: () {},
        ),

        CategoryCard(
          icon: gameIcon,
          text: "Game",
          subtitle: "Game section",
          press: () {},
        ),

        CategoryCard(
          icon: giftIcon,
          text: "Daily Gift",
          subtitle: "Manage gifts",
          press: () {},
        ),

        CategoryCard(
          icon: discoverIcon,
          text: "More",
          subtitle: "More services",
          press: () {},
        ),

        
        Obx(
          () => CategoryCard(
            icon: userListIcon,
            text: "Users",
            subtitle: admingetxcontroller.is_loading.value
                ? "Loading..."
                : "Send notification",
          isLoading: admingetxcontroller.is_loading.value,
            press: () {
              if (!admingetxcontroller.is_loading.value) {
                admingetxcontroller.fetchUserList();
              }
            },
        )),

        CategoryCard(
          icon: driverIcon,
          text: "Drivers",
          subtitle: "Manage drivers",
          press: () {
            admingetxcontroller.loadDrivers();
          },
        ),

        CategoryCard(
          icon: requestIcon,
          text: "Requests",
          subtitle: "Driver requests",
          press: () {
            admingetxcontroller.fetchDriveList();
          },
        ),

        CategoryCard(
          icon: offerIcon,
          text: "Offer",
          subtitle: "Manage offers",
          press: () {},
        ),

        Obx(
          () => CategoryCard(
            icon: notificationIcon,
            text: "Notify",
            subtitle: "nonigivation",
            isLoading: admingetxcontroller.is_loading.value,
            press: () {
            },
          ),
        ),
      ],
    );
  }
}

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.icon,
    required this.text,
    required this.subtitle,
    required this.press,
    this.isLoading = false,
  });

  final String icon;
  final String text;
  final String subtitle;
  final GestureTapCallback press;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: press,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: borderColor,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.035),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                height: 48,
                width: 48,
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: lightMaroon,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: isLoading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: maroon,
                        ),
                      )
                    : SvgPicture.string(
                        icon,
                        colorFilter: const ColorFilter.mode(
                          maroon,
                          BlendMode.srcIn,
                        ),
                      ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      text,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: textDark,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: textGrey,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* =========================
   SVG ICONS
   ========================= */

const flashIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24"
fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M13 2L4 14H11L10 22L20 9H13L13 2Z"
fill="#800000"/>
</svg>
''';

const billIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24"
fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M6 2H18C19.1 2 20 2.9 20 4V22L17 20L14 22L11 20L8 22L5 20L4 22V4C4 2.9 4.9 2 6 2Z"
fill="#800000"/>
</svg>
''';

const gameIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24"
fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M21 6H3C1.9 6 1 6.9 1 8V16C1 17.1 1.9 18 3 18H21C22.1 18 23 17.1 23 16V8C23 6.9 22.1 6 21 6ZM8 13H6V15H5V13H3V12H5V10H6V12H8V13ZM17.5 15C16.67 15 16 14.33 16 13.5C16 12.67 16.67 12 17.5 12C18.33 12 19 12.67 19 13.5C19 14.33 18.33 15 17.5 15ZM20 11C19.45 11 19 10.55 19 10C19 9.45 19.45 9 20 9C20.55 9 21 9.45 21 10C21 10.55 20.55 11 20 11Z"
fill="#800000"/>
</svg>
''';

const giftIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24"
fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M20 7H16.82C17.53 6.23 18 5.2 18 4C18 2.34 16.66 1 15 1C13.9 1 12.93 1.6 12.4 2.5L12 3.16L11.6 2.5C11.07 1.6 10.1 1 9 1C7.34 1 6 2.34 6 4C6 5.2 6.47 6.23 7.18 7H4C2.9 7 2 7.9 2 9V12C2 13.1 2.9 14 4 14V21C4 22.1 4.9 23 6 23H18C19.1 23 20 22.1 20 21V14C21.1 14 22 13.1 22 12V9C22 7.9 21.1 7 20 7Z"
fill="#800000"/>
</svg>
''';

const discoverIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24"
fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M12 2C6.48 2 2 6.48 2 12C2 17.52 6.48 22 12 22C17.52 22 22 17.52 22 12C22 6.48 17.52 2 12 2ZM14.5 14.5L8 17L10.5 10.5L17 8L14.5 14.5Z"
fill="#800000"/>
</svg>
''';

const userListIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24"
fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M16 11C17.66 11 18.99 9.66 18.99 8C18.99 6.34 17.66 5 16 5C15.7 5 15.42 5.05 15.15 5.13C15.68 5.93 16 6.9 16 8C16 9.1 15.68 10.07 15.15 10.87C15.42 10.95 15.7 11 16 11ZM8 11C9.66 11 10.99 9.66 10.99 8C10.99 6.34 9.66 5 8 5C6.34 5 5 6.34 5 8C5 9.66 6.34 11 8 11ZM16 13C13.67 13 9 14.17 9 16.5V19H23V16.5C23 14.17 18.33 13 16 13ZM8 13C5.67 13 1 14.17 1 16.5V19H15V16.5C15 15.66 15.23 14.94 15.62 14.32C14.25 13.56 10.36 13 8 13Z"
fill="#800000"/>
</svg>
''';

const driverIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24"
fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M18.92 6.01C18.72 5.42 18.16 5 17.5 5H6.5C5.84 5 5.29 5.42 5.08 6.01L3 12V20C3 20.55 3.45 21 4 21H5C5.55 21 6 20.55 6 20V19H18V20C18 20.55 18.45 21 19 21H20C20.55 21 21 20.55 21 20V12L18.92 6.01ZM6.5 16C5.67 16 5 15.33 5 14.5C5 13.67 5.67 13 6.5 13C7.33 13 8 13.67 8 14.5C8 15.33 7.33 16 6.5 16ZM17.5 16C16.67 16 16 15.33 16 14.5C16 13.67 16.67 13 17.5 13C18.33 13 19 13.67 19 14.5C19 15.33 18.33 16 17.5 16ZM5 11L6.5 7H17.5L19 11H5Z"
fill="#800000"/>
</svg>
''';

const requestIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24"
fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M19 3H5C3.9 3 3 3.9 3 5V19C3 20.1 3.9 21 5 21H19C20.1 21 21 20.1 21 19V5C21 3.9 20.1 3 19 3ZM17 12H13V16H11V12H7V10H11V6H13V10H17V12Z"
fill="#800000"/>
</svg>
''';

const offerIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24"
fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M20.59 13.41L11 3.83V2H4V9H5.83L15.41 18.59C16.19 19.37 17.46 19.37 18.24 18.59L20.59 16.24C21.37 15.46 21.37 14.19 20.59 13.41ZM7.5 7C6.67 7 6 6.33 6 5.5C6 4.67 6.67 4 7.5 4C8.33 4 9 4.67 9 5.5C9 6.33 8.33 7 7.5 7Z"
fill="#800000"/>
</svg>
''';

const notificationIcon = '''
<svg width="24" height="24" viewBox="0 0 24 24"
fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M12 22C13.1 22 14 21.1 14 20H10C10 21.1 10.9 22 12 22ZM18 16V11C18 7.93 16.36 5.36 13.5 4.68V4C13.5 3.17 12.83 2.5 12 2.5C11.17 2.5 10.5 3.17 10.5 4V4.68C7.64 5.36 6 7.92 6 11V16L4 18V19H20V18L18 16Z"
fill="#800000"/>
</svg>
''';