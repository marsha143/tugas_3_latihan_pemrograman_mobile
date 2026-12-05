
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import 'package:taks_management_app/app/routes/app_pages.dart';
import 'package:taks_management_app/app/utils/style/AppColor.dart';

class header extends StatelessWidget {
  const header({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.isPhone ? 80 : 110,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.isPhone ? 12 : 30,
          vertical: 20,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // TITLE
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Tasks Management",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: context.isPhone ? 16 : 22,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryText,
                    ),
                  ),

                  if (!context.isPhone) ...[
                    SizedBox(height: 5),
                    Text(
                      "Welcome back! Manage your tasks today.",
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColor.secondaryText,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            if (!context.isPhone) ...[
              Spacer(),

              // SEARCH BAR
              Expanded(
                child: SizedBox(
                  height: 45,
                  child: TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColor.surface,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 15,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppColor.border,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppColor.primary,
                        ),
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColor.secondaryText,
                      ),
                      hintText: 'Search tasks...',
                      hintStyle: TextStyle(
                        color: AppColor.secondaryText,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 20),
            ],

            // NOTIFICATION
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: AppColor.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColor.border,
                ),
              ),
              child: IconButton(
                onPressed: () {},
                icon: Icon(
                  Ionicons.notificationsOutline,
                  color: AppColor.secondaryText,
                  size: 20,
                ),
              ),
            ),

            SizedBox(width: context.isPhone ? 5 : 15),

            // SIGN OUT
            GestureDetector(
              onTap: () {
                Get.defaultDialog(
                  title: "Sign Out",
                  content: const Text(
                    "Are you sure you want to sign out?",
                  ),
                  cancel: ElevatedButton(
                    onPressed: () => Get.back(),
                    child: const Text("Cancel"),
                  ),
                  confirm: ElevatedButton(
                    onPressed: () =>
                        Get.offAllNamed(Routes.LOGIN),
                    child: const Text("Sign Out"),
                  ),
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.isPhone ? 9 : 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColor.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColor.border,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Ionicons.logOutOutline,
                      color: AppColor.secondaryText,
                      size: 20,
                    ),

                    if (!context.isPhone) ...[
                      SizedBox(width: 7),
                      Text(
                        "Sign Out",
                        style: TextStyle(
                          color: AppColor.primaryText,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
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
