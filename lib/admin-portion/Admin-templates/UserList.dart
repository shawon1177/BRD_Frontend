import 'package:brd/admin-portion/AdmingetXcontroller/AdmingetxController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Userlist extends StatelessWidget {
  Userlist({super.key});

  final Admingetxcontroller controller =
      Get.put(Admingetxcontroller());

  static const Color maroon =
      Color(0xFF800000);

  static const Color maroonDark =
      Color(0xFF5C0000);

  static const Color surface =
      Color(0xFFF7F7F9);

  static const Color ink =
      Color(0xFF1A1A1A);

  static const Color sub =
      Color(0xFF6B7280);

  static const Color line =
      Color(0xFFE5E7EB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surface,

      appBar: PreferredSize(
        preferredSize:
            const Size.fromHeight(140),

        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                maroon,
                maroonDark,
              ],
            ),
          ),

          child: SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                16,
                8,
                16,
                12,
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  /// TOP BAR
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                        onPressed: () =>
                            Get.back(),
                      ),

                      const SizedBox(width: 4),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [
                            Text(
                              "User Directory",
                              style: TextStyle(
                                color:
                                    Colors.white,
                                fontSize: 18,
                                fontWeight:
                                    FontWeight
                                        .w700,
                              ),
                            ),

                            Text(
                              "Manage all platform users",
                              style: TextStyle(
                                color: Colors
                                    .white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Obx(
                        () => Container(
                          padding:
                              const EdgeInsets
                                  .symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),

                          decoration:
                              BoxDecoration(
                            color: Colors.white
                                .withOpacity(
                                    0.18),

                            borderRadius:
                                BorderRadius
                                    .circular(
                                        20),
                          ),

                          child: Text(
                            "${controller.user.length}",

                            style:
                                const TextStyle(
                              color:
                                  Colors.white,
                              fontWeight:
                                  FontWeight
                                      .w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  /// SEARCH
                  Container(
                    height: 44,

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                              12),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(
                                  0.08),

                          blurRadius: 12,

                          offset:
                              const Offset(
                            0,
                            4,
                          ),
                        ),
                      ],
                    ),

                    child: TextField(
                      controller: controller
                          .usersearchController,

                      onChanged: (value) {
                        controller.searchUser();
                      },

                      style: const TextStyle(
                        color: ink,
                        fontSize: 14,
                      ),

                      decoration:
                          InputDecoration(
                        contentPadding:
                            const EdgeInsets
                                .symmetric(
                          vertical: 8,
                        ),

                        hintText:
                            "Search name, phone, email",

                        hintStyle:
                            const TextStyle(
                          color: sub,
                          fontSize: 13,
                        ),

                        prefixIcon:
                            const Icon(
                          Icons.search,
                          color: maroon,
                        ),

                        suffixIcon:
                            IconButton(
                          icon: const Icon(
                            Icons
                                .close_rounded,
                            color: sub,
                          ),

                          onPressed: () =>
                              controller
                                  .clearuserSearch(),
                        ),

                        border:
                            InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      body: Obx(() {
        /// LOADING
        if (controller.is_loading.value) {
          return const Center(
            child:
                CircularProgressIndicator(
              color: maroon,
            ),
          );
        }

        /// EMPTY
        if (controller.user.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize:
                  MainAxisSize.min,

              children: [
                Container(
                  padding:
                      const EdgeInsets.all(
                          20),

                  decoration: BoxDecoration(
                    color:
                        maroon.withOpacity(
                            0.08),

                    shape: BoxShape.circle,
                  ),

                  child: const Icon(
                    Icons
                        .person_off_outlined,
                    color: maroon,
                    size: 40,
                  ),
                ),

                const SizedBox(height: 14),

                const Text(
                  "No Users Found",

                  style: TextStyle(
                    color: ink,
                    fontSize: 16,
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  "Try adjusting your search",

                  style: TextStyle(
                    color: sub,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        }

        /// USER LIST
        return ListView.builder(
          itemCount:
              controller.user.length,

          padding:
              const EdgeInsets.fromLTRB(
            14,
            14,
            14,
            24,
          ),

          itemBuilder:
              (context, index) {
            final user =
                controller.user[index];

            return _userCard(user);
          },
        );
      }),
    );
  }

  Widget _userCard(dynamic user) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(16),

        border: Border.all(
          color: line,
        ),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(
                    0.03),

            blurRadius: 14,

            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Padding(
        padding: const EdgeInsets.all(14),

        child: Row(
          children: [
            /// AVATAR
            Container(
              width: 50,
              height: 50,

              decoration: BoxDecoration(
                gradient:
                    const LinearGradient(
                  colors: [
                    maroon,
                    maroonDark,
                  ],
                ),

                borderRadius:
                    BorderRadius.circular(
                        14),
              ),

              alignment: Alignment.center,

              child: Text(
                (user.fullName
                            ?.toString()
                            .isNotEmpty ??
                        false)
                    ? user.fullName
                        .toString()[0]
                        .toUpperCase()
                    : "U",

                style: const TextStyle(
                  color: Colors.white,
                  fontWeight:
                      FontWeight.w700,
                  fontSize: 18,
                ),
              ),
            ),

            const SizedBox(width: 14),

            /// USER INFO
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [
                  Text(
                    user.fullName ??
                        "Unknown User",

                    maxLines: 1,

                    overflow:
                        TextOverflow
                            .ellipsis,

                    style:
                        const TextStyle(
                      color: ink,
                      fontSize: 15,
                      fontWeight:
                          FontWeight
                              .w700,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    user.email ?? "—",

                    maxLines: 1,

                    overflow:
                        TextOverflow
                            .ellipsis,

                    style:
                        const TextStyle(
                      color: sub,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(
                        Icons.phone_outlined,
                        color: maroon,
                        size: 14,
                      ),

                      const SizedBox(
                          width: 5),

                      Expanded(
                        child: Text(
                          user.phone ??
                              "No Number",

                          overflow:
                              TextOverflow
                                  .ellipsis,

                          style:
                              const TextStyle(
                            color: ink,
                            fontSize: 12,
                            fontWeight:
                                FontWeight
                                    .w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// ACTIONS
            Column(
              children: [
                IconButton(
                  icon: Container(
                    padding:
                        const EdgeInsets
                            .all(8),

                    decoration:
                        BoxDecoration(
                      color: maroon
                          .withOpacity(
                              0.08),

                      borderRadius:
                          BorderRadius
                              .circular(
                                  10),
                    ),

                    child: const Icon(
                      Icons
                          .visibility_outlined,

                      color: maroon,
                      size: 18,
                    ),
                  ),

                  onPressed: () {
                    print(
                        "Viewing ${user.id}");
                  },
                ),

                const SizedBox(height: 4),

                IconButton(
                  icon: Container(
                    padding:
                        const EdgeInsets
                            .all(8),

                    decoration:
                        BoxDecoration(
                      color: Colors.red
                          .withOpacity(
                              0.08),

                      borderRadius:
                          BorderRadius
                              .circular(
                                  10),
                    ),

                    child: const Icon(
                      Icons
                          .delete_outline,

                      color:
                          Colors.redAccent,
                      size: 18,
                    ),
                  ),

                  onPressed: () {
                    print(
                        "Deleting ${user.id}");
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}