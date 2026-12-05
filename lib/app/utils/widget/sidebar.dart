import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import 'package:taks_management_app/app/routes/app_pages.dart';
import 'package:taks_management_app/app/utils/style/AppColor.dart';

class sidebar extends StatelessWidget {
  const sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 0,
      width: 250,
      child: Container(
        height: Get.height,
        color: AppColor.surface,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // LOGO
              // LOGO
              Container(
                height: 100,
                padding: const EdgeInsets.only(top: 30, left: 15, right: 15),
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: Image.asset('assets/images/logo.png')),

                    if (context.isPhone)
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.close,
                          color: AppColor.secondaryText,
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              // MENU 1 - HOME
              menuItem(
                title: 'Home',
                icon: Ionicons.homeOutline,
                activeIcon: Ionicons.home,
                route: Routes.HOMESCREEN,
              ),

              // MENU 2 - TASKS
              menuItem(
                title: 'Tasks',
                icon: Ionicons.cubeOutline,
                activeIcon: Ionicons.cube,
                route: Routes.TAKS,
              ),

              // MENU 3 - FRIENDS
              menuItem(
                title: 'Friends',
                icon: Ionicons.peopleOutline,
                activeIcon: Ionicons.people,
                route: Routes.FRIENDS,
              ),

              // MENU 4 - PROFILE
              menuItem(
                title: 'Profile',
                icon: Ionicons.personOutline,
                activeIcon: Ionicons.person,
                route: Routes.PROFILE,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// MENU ITEM
class menuItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final IconData activeIcon;
  final String route;

  const menuItem({
    super.key,
    required this.title,
    required this.icon,
    required this.activeIcon,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    bool isActive = Get.currentRoute == route;

    return SizedBox(
      height: 90,
      child: Center(
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {
            if (context.isPhone) {
              Navigator.pop(context);
            }

            if (!isActive) {
              Get.toNamed(route);
            }
          },
          child: Container(
            height: 65,
            width: 110,
            decoration: BoxDecoration(
              color: isActive
                  ? AppColor.primary.withOpacity(0.10)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isActive ? activeIcon : icon,
                  color: isActive ? AppColor.primary : AppColor.secondaryText,
                  size: 25,
                ),
                const SizedBox(height: 5),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                    color: isActive ? AppColor.primary : AppColor.secondaryText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
