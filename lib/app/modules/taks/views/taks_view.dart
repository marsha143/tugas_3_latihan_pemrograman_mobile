
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taks_management_app/app/modules/homescreen/views/homescreen_view.dart';
import 'package:taks_management_app/app/utils/style/AppColor.dart';
import 'package:taks_management_app/app/utils/widget/sidebar.dart';
import 'package:taks_management_app/app/utils/widget/header.dart';

import '../controllers/taks_controller.dart';

class TaksView extends GetView<TaksController> {
  const TaksView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      // DRAWER UNTUK TAMPILAN HP
      drawer: context.isPhone ? const sidebar() : null,

      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // SIDEBAR DESKTOP / HAMBURGER HP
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
                // HEADER
                header(),

                // TASK CONTENT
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
                          'My Tasks',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: AppColor.primaryText,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Manage and track all your tasks here.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColor.secondaryText,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // TASK CARD
                        taskCard(
                          title: 'Design Homepage',
                          category: 'UI/UX Design',
                          status: 'Completed',
                          progress: 1.0,
                          color: AppColor.success,
                        ),

                        const SizedBox(height: 15),

                        taskCard(
                          title: 'Build Login Page',
                          category: 'Development',
                          status: 'In Progress',
                          progress: 0.6,
                          color: AppColor.primary,
                        ),

                        const SizedBox(height: 15),

                        taskCard(
                          title: 'Create Database',
                          category: 'Database',
                          status: 'Pending',
                          progress: 0.2,
                          color: AppColor.warning,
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
