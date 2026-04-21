import 'package:brd/Car-Owner/templets/UserProfile.dart';
import 'package:brd/GETX/GetxFunctions/UserGetxController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class Accountview extends StatelessWidget {
  Accountview({super.key});
  final Usergetxcontroller controller = Get.put(Usergetxcontroller());

  @override
  Widget build(BuildContext context) {
    String email = controller.box.read("email") ?? "";
    String fullName = controller.box.read("fullName") ?? "";
    String phoneNumber = controller.box.read("phone") ?? "";
    String userProfile = controller.box.read("profilePicture") ?? "";
    String bio = controller.box.read("bio") ?? "";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          Obx(() {
            final hasProfile =
                controller.profilePicture.value.isNotEmpty &&
                controller.bio.value.isNotEmpty;

            return hasProfile
                ? IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      showUpdateProfileModal(context);
                    },
                  )
                : const SizedBox();
          }),
        ],
      ),

      // ✅ RESPONSIVE BODY
      body: Obx(() {
        if (controller.profileloading.value) {
          return const Center(
            child: SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
              ),
            ),
          );
        }
        return LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: ProfilePic()),
                    const SizedBox(height: 20),

                    ProfileMenu(text: "Name : $fullName", press: () {}),
                    ProfileMenu(text: "Email : $email", press: () {}),
                    ProfileMenu(text: "Phone : $phoneNumber", press: () {}),
                    const SizedBox(height: 10),
                    ProfileMenu(
                      text: "Address : ${controller.box.read('bio') ?? ''}",
                    ),

                    const SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Obx(() {
                        final hasProfile =
                            controller.profilePicture.value.isNotEmpty &&
                            controller.bio.value.isNotEmpty;

                        return Column(
                          children: [
                            if (hasProfile)
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {
                                        showEditProfileModal(context);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(
                                          0xFFF5F6F9,
                                        ),
                                        elevation: 0,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 14,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            0,
                                          ),
                                        ),
                                      ),
                                      child: const Text(
                                        "Edit Profile",
                                        style: TextStyle(
                                          color: Color(0xFF757575),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {
                                        showDeleteDialog(context);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red.shade50,
                                      ),
                                      child: const Text(
                                        "Delete",
                                        style: TextStyle(color: Colors.red),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            else
                              Center(
                                child: ElevatedButton(
                                  onPressed: () {
                                    showEditProfileModal(context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFF5F6F9),
                                  ),
                                  child: const Text(
                                    "Add Profile",
                                    style: TextStyle(color: Color(0xFF757575)),
                                  ),
                                ),
                              ),

                            // 🔴 Delete button in center when no profile
                            if (!hasProfile)
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Center(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      showDeleteDialog(context);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red.shade50,
                                    ),
                                    child: const Text(
                                      "Delete",
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      }),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}

class ProfilePic extends StatelessWidget {
  ProfilePic({Key? key}) : super(key: key);
  final Usergetxcontroller controller = Get.put(Usergetxcontroller());

  @override
  Widget build(BuildContext context) {
    String profilePicture = controller.box.read("profilePicture") ?? "";

    return LayoutBuilder(
      builder: (context, constraints) {
        double size = constraints.maxWidth * 0.35;
        if (size > 120) size = 120;
        if (size < 90) size = 90;

        return SizedBox(
          height: size,
          width: size,
          child: Stack(
            fit: StackFit.expand,
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(backgroundImage: NetworkImage(profilePicture)),
            ],
          ),
        );
      },
    );
  }
}

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({Key? key, required this.text, this.press})
    : super(key: key);

  final String text;
  final VoidCallback? press;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),

          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        ),
        onPressed: press,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFF757575),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

const cameraIcon =
    '''<svg width="20" height="16" viewBox="0 0 20 16" fill="none" xmlns="http://www.w3.org/2000/svg">
<path fill-rule="evenodd" clip-rule="evenodd" d="M10 12.0152C8.49151 12.0152 7.26415 10.8137 7.26415 9.33902C7.26415 7.86342 8.49151 6.6619 10 6.6619C11.5085 6.6619 12.7358 7.86342 12.7358 9.33902C12.7358 10.8137 11.5085 12.0152 10 12.0152ZM10 5.55543C7.86698 5.55543 6.13208 7.25251 6.13208 9.33902C6.13208 11.4246 7.86698 13.1217 10 13.1217C12.133 13.1217 13.8679 11.4246 13.8679 9.33902C13.8679 7.25251 12.133 5.55543 10 5.55543ZM18.8679 13.3967C18.8679 14.2226 18.1811 14.8935 17.3368 14.8935H2.66321C1.81887 14.8935 1.13208 14.2226 1.13208 13.3967V5.42346C1.13208 4.59845 1.81887 3.92664 2.66321 3.92664H4.75C5.42453 3.92664 6.03396 3.50952 6.26604 2.88753L6.81321 1.41746C6.88113 1.23198 7.06415 1.10739 7.26604 1.10739H12.734C12.9358 1.10739 13.1189 1.23198 13.1877 1.41839L13.734 2.88845C13.966 3.50952 14.5755 3.92664 15.25 3.92664H17.3368C18.1811 3.92664 18.8679 4.59845 18.8679 5.42346V13.3967ZM17.3368 2.82016H15.25C15.0491 2.82016 14.867 2.69466 14.7972 2.50917L14.2519 1.04003C14.0217 0.418041 13.4113 0 12.734 0H7.26604C6.58868 0 5.9783 0.418041 5.74906 1.0391L5.20283 2.50825C5.13302 2.69466 4.95094 2.82016 4.75 2.82016H2.66321C1.19434 2.82016 0 3.98846 0 5.42346V13.3967C0 14.8326 1.19434 16 2.66321 16H17.3368C18.8057 16 20 14.8326 20 13.3967V5.42346C20 3.98846 18.8057 2.82016 17.3368 2.82016Z" fill="#757575"/>
</svg>
''';

// ================= DELETE DIALOG =================
void showDeleteDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Delete Account"),
        content: const Text("Are you sure you want to delete your account?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      );
    },
  );
}

//  EDIT MODAL 

void showEditProfileModal(BuildContext context) {
  final Usergetxcontroller controller = Get.put(Usergetxcontroller());
  String userProfile = controller.box.read("profilePicture") ?? "";
  String bio = controller.box.read('bio');

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.75,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            controller: scrollController,
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                top: 20,
                left: 16,
                right: 16,
              ),
              child: Column(
                children: [
                  Text(
                    "Add Profile",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  // PROFILE IMAGE (FIXED) 
                  Obx(() {
                    if (controller.profileloading.value) {
                      return const Center(
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.blue,
                            ),
                            backgroundColor: Colors.blue,
                          ),
                        ),
                      );
                    }
                    return Center(
                      child: SizedBox(
                        height: 115,
                        width: 115,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircleAvatar(
                              radius: 55,
                              backgroundImage:
                                  controller.profileImage.value != null
                                  ? FileImage(controller.profileImage.value!)
                                  : NetworkImage(userProfile),
                              child: controller.profileImage.value == null
                                  ? null
                                  : null,
                            ),

                            Positioned(
                              right: -10,
                              bottom: 0,
                              child: SizedBox(
                                height: 40,
                                width: 40,
                                child: TextButton(
                                  onPressed: () {
                                    Get.defaultDialog(
                                      title: "Change Profile Picture",
                                      content: Column(
                                        children: [
                                          TextButton(
                                            onPressed: () {
                                              controller.subfunction(
                                                'chose from gallery',
                                              );
                                              Get.back();
                                            },
                                            child: const Text("Gallery"),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              controller.subfunction(
                                                'take a photo',
                                              );
                                              Get.back();
                                            },
                                            child: const Text("Camera"),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  style: TextButton.styleFrom(
                                    backgroundColor: const Color(0xFFF5F6F9),
                                    shape: const CircleBorder(),
                                  ),
                                  child: SvgPicture.string(cameraIcon),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 20),

                  // ================= BIO FIELD =================
                  TextField(
                    controller: controller.bioController,
                    decoration: const InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFF5F6F9),
                      hintText: "address",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ================= SAVE BUTTON =================
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        controller.profilePicture.value =
                            controller.box.read('profilePicture') ?? '';

                        controller.bio.value = controller.box.read('bio') ?? '';

                        controller.uploadUserProfile(
                          controller.bioController.text,
                        );

                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF5F6F9),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0),
                        ),
                      ),
                      child: const Text(
                        "Save Changes",
                        style: TextStyle(color: Color(0xFF757575)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

// ================= EDIT MODAL =================
void showUpdateProfileModal(BuildContext context) {
  final Usergetxcontroller controller = Get.put(Usergetxcontroller());
  String userProfile = controller.box.read("profilePicture") ?? "";
  

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.75,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            controller: scrollController,
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                top: 20,
                left: 16,
                right: 16,
              ),
              child: Column(
                children: [
                  Text(
                    "Edit Profile",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  // ================= PROFILE IMAGE (FIXED) =================
                  Obx(() {
                    if (controller.profileloading.value) {
                      return const Center(
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.blue,
                            ),
                            backgroundColor: Colors.blue,
                          ),
                        ),
                      );
                    }
                    return Center(
                      child: SizedBox(
                        height: 115,
                        width: 115,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircleAvatar(
                              radius: 55,
                              backgroundImage:
                                  controller.profileImage.value != null
                                  ? FileImage(controller.profileImage.value!)
                                  : NetworkImage(userProfile),
                              child: controller.profileImage.value == null
                                  ? null
                                  : null,
                            ),

                            Positioned(
                              right: -10,
                              bottom: 0,
                              child: SizedBox(
                                height: 40,
                                width: 40,
                                child: TextButton(
                                  onPressed: () {
                                    Get.defaultDialog(
                                      title: "Change Profile Picture",
                                      content: Column(
                                        children: [
                                          TextButton(
                                            onPressed: () {
                                              controller.subfunction(
                                                'chose from gallery',
                                              );
                                              Get.back();
                                            },
                                            child: const Text("Gallery"),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              controller.subfunction(
                                                'take a photo',
                                              );
                                              Get.back();
                                            },
                                            child: const Text("Camera"),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  style: TextButton.styleFrom(
                                    backgroundColor: const Color(0xFFF5F6F9),
                                    shape: const CircleBorder(),
                                  ),
                                  child: SvgPicture.string(cameraIcon),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 20),

                  // ================= BIO FIELD =================
                 TextField(
                    controller: controller.user_bio,
                    decoration: const InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFF5F6F9),
                      hintText: "address",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ================= SAVE BUTTON =================
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        controller.UpdateUserProfile();

                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF5F6F9),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0),
                        ),
                      ),
                      child: const Text(
                        "Save Changes",
                        style: TextStyle(color: Color(0xFF757575)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
