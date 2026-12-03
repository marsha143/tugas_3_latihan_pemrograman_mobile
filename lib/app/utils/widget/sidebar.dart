import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import 'package:taks_management_app/app/routes/app_pages.dart';

class sidebar extends StatelessWidget {
  const sidebar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 0,
      child: Container(
        height: Get.height,
        color: Colors.blue[100],
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // LOGO
              Container(
                height: 100,
                padding: const EdgeInsets.only(top: 30),
                width: double.infinity,
                alignment: Alignment.topCenter,
                child: Image.asset('assets/images/logo.png'),
              ),
    
              const SizedBox(height: 50),
    
              // Menu 1 - Home
              SizedBox(
                height: 100,
                child: Center(
                  child: InkWell(
                    onTap: () => Get.toNamed(Routes.HOMESCREEN),
                    child: Column(
                      children: [
                        Container(
                          height: 40,
                          width: 100,
                          decoration:
                              Get.currentRoute == Routes.HOMESCREEN
                                  ? BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(40),
                                      color: Colors.white,
                                    )
                                  : const BoxDecoration(),
                          child: Icon(
                            Get.currentRoute == Routes.HOMESCREEN
                                ? Ionicons.home
                                : Ionicons.homeOutline,
                            color: Colors.grey,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'home',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
    
              // Menu 2 - Tasks
              SizedBox(
                height: 100,
                child: Center(
                  child: InkWell(
                    onTap: () => Get.toNamed(Routes.TAKS),
                    child: Column(
                      children: [
                        Container(
                          height: 40,
                          width: 100,
                          decoration:
                              Get.currentRoute == Routes.TAKS
                                  ? BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(40),
                                      color: Colors.white,
                                    )
                                  : const BoxDecoration(),
                          child: Icon(
                            Get.currentRoute == Routes.TAKS
                                ? Ionicons.cube
                                : Ionicons.cubeOutline,
                            color: Colors.grey,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'tasks',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
    
              // Menu 3 - Friends
              SizedBox(
                height: 100,
                child: Center(
                  child: InkWell(
                    onTap: () => Get.toNamed(Routes.FRIENDS),
                    child: Column(
                      children: [
                        Container(
                          height: 40,
                          width: 100,
                          decoration:
                              Get.currentRoute == Routes.FRIENDS
                                  ? BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(40),
                                      color: Colors.white,
                                    )
                                  : const BoxDecoration(),
                          child: Icon(
                            Get.currentRoute == Routes.FRIENDS
                                ? Ionicons.people
                                : Ionicons.peopleOutline,
                            color: Colors.grey,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'friends',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
    
              // Menu 4 - Profile
              SizedBox(
                height: 100,
                child: Center(
                  child: InkWell(
                    onTap: () => Get.toNamed(Routes.PROFILE),
                    child: Column(
                      children: [
                        Container(
                          height: 40,
                          width: 100,
                          decoration:
                              Get.currentRoute == Routes.PROFILE
                                  ? BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(40),
                                      color: Colors.white,
                                    )
                                  : const BoxDecoration(),
                          child: Icon(
                            Get.currentRoute == Routes.PROFILE
                                ? Ionicons.person
                                : Ionicons.personOutline,
                            color: Colors.grey,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'profile',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
