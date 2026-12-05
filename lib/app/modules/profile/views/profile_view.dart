
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taks_management_app/app/utils/style/AppColor.dart';
import 'package:taks_management_app/app/utils/widget/sidebar.dart';
import 'package:taks_management_app/app/utils/widget/header.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      drawer: context.isPhone ? const sidebar() : null,

      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // SIDEBAR / HAMBURGER
          if (context.isPhone)
            SizedBox(
              width: 55,
              child: Align(
                alignment: Alignment.topCenter,
                child: Builder(
                  builder: (context) => IconButton(
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                    icon: const Icon(Icons.menu),
                  ),
                ),
              ),
            )
          else
            const Expanded(
              flex: 2,
              child: sidebar(),
            ),

          // CONTENT
          Expanded(
            flex: 15,
            child: Column(
              children: [
                header(),

                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(
                      context.isPhone ? 15 : 30,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // TITLE
                        const Text(
                          'My Profile',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: AppColor.primaryText,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Manage your personal information.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColor.secondaryText,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // PROFILE CARD
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(25),
                          decoration: BoxDecoration(
                            color: AppColor.surface,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: AppColor.border,
                            ),
                          ),
                          child: Column(
                            children: [
                              const CircleAvatar(
                                radius: 45,
                                backgroundColor: Color(0xFFE8F0FF),
                                child: Icon(
                                  Icons.person,
                                  size: 50,
                                  color: AppColor.primary,
                                ),
                              ),

                              const SizedBox(height: 15),

                              const Text(
                                'Your Name',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.primaryText,
                                ),
                              ),

                              const SizedBox(height: 5),

                              const Text(
                                'yourname@email.com',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColor.secondaryText,
                                ),
                              ),

                              const SizedBox(height: 20),

                              ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.edit),
                                label: const Text('Edit Profile'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColor.primary,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 25,
                                    vertical: 13,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        // PERSONAL INFORMATION
                        const Text(
                          'Personal Information',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColor.primaryText,
                          ),
                        ),

                        const SizedBox(height: 15),

                        profileInfo(
                          icon: Icons.person_outline,
                          title: 'Full Name',
                          value: 'Your Name',
                        ),

                        const SizedBox(height: 12),

                        profileInfo(
                          icon: Icons.email_outlined,
                          title: 'Email Address',
                          value: 'yourname@email.com',
                        ),

                        const SizedBox(height: 12),

                        profileInfo(
                          icon: Icons.phone_outlined,
                          title: 'Phone Number',
                          value: 'Not added yet',
                        ),

                        const SizedBox(height: 12),

                        profileInfo(
                          icon: Icons.calendar_today_outlined,
                          title: 'Member Since',
                          value: 'December 2026',
                        ),

                        const SizedBox(height: 25),

                        // ACCOUNT SETTINGS
                        const Text(
                          'Account Settings',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColor.primaryText,
                          ),
                        ),

                        const SizedBox(height: 15),

                        profileMenu(
                          icon: Icons.lock_outline,
                          title: 'Change Password',
                        ),

                        const SizedBox(height: 12),

                        profileMenu(
                          icon: Icons.notifications_outlined,
                          title: 'Notification Settings',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// PROFILE INFORMATION
class profileInfo extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const profileInfo({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColor.border),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColor.primary,
            size: 23,
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColor.secondaryText,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColor.primaryText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// PROFILE MENU
class profileMenu extends StatelessWidget {
  final IconData icon;
  final String title;

  const profileMenu({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColor.border),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColor.secondaryText,
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: AppColor.primaryText,
              ),
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            size: 15,
            color: AppColor.secondaryText,
          ),
        ],
      ),
    );
  }
}
