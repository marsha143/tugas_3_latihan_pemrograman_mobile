
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taks_management_app/app/utils/widget/header.dart';
import 'package:taks_management_app/app/utils/widget/sidebar.dart';
import '../controllers/homescreen_controller.dart';
import 'package:taks_management_app/app/utils/style/AppColor.dart';

class HomescreenView extends GetView<HomescreenController> {
  const HomescreenView({super.key});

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
                header(),

                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(context.isPhone ? 12 : 30),
                    margin: EdgeInsets.all(context.isPhone ? 5 : 10),
                    decoration: BoxDecoration(
                      color: AppColor.background,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    // DASHBOARD CONTENT
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // WELCOME SECTION
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(
                              context.isPhone ? 20 : 30,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  AppColor.primary,
                                  Color(0xFF6495F5),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Hello, Welcome Back! 👋",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: context.isPhone ? 20 : 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "Let's organize your tasks and get things done.",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(height: 20),
                                ElevatedButton.icon(
                                  onPressed: () {},
                                  icon: Icon(Icons.add),
                                  label: Text("Add New Task"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: AppColor.primary,
                                    elevation: 0,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 15,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 30),

                          // STATISTICS TITLE
                          Text(
                            "Overview",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColor.primaryText,
                            ),
                          ),

                          SizedBox(height: 15),

                          // STATISTICS
                          if (context.isPhone)
                            Column(
                              children: [
                                statCard(
                                  title: "Total Tasks",
                                  value: "24",
                                  icon: Icons.assignment_outlined,
                                  color: AppColor.primary,
                                ),
                                SizedBox(height: 15),
                                statCard(
                                  title: "Completed",
                                  value: "16",
                                  icon: Icons.check_circle_outline,
                                  color: AppColor.success,
                                ),
                                SizedBox(height: 15),
                                statCard(
                                  title: "Pending",
                                  value: "08",
                                  icon: Icons.pending_actions,
                                  color: AppColor.warning,
                                ),
                              ],
                            )
                          else
                            Row(
                              children: [
                                Expanded(
                                  child: statCard(
                                    title: "Total Tasks",
                                    value: "24",
                                    icon: Icons.assignment_outlined,
                                    color: AppColor.primary,
                                  ),
                                ),
                                SizedBox(width: 15),
                                Expanded(
                                  child: statCard(
                                    title: "Completed",
                                    value: "16",
                                    icon: Icons.check_circle_outline,
                                    color: AppColor.success,
                                  ),
                                ),
                                SizedBox(width: 15),
                                Expanded(
                                  child: statCard(
                                    title: "Pending",
                                    value: "08",
                                    icon: Icons.pending_actions,
                                    color: AppColor.warning,
                                  ),
                                ),
                              ],
                            ),

                          SizedBox(height: 30),

                          // RECENT TASKS
                          Text(
                            "Recent Tasks",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColor.primaryText,
                            ),
                          ),

                          SizedBox(height: 15),

                          taskCard(
                            title: "Design Homepage",
                            category: "UI/UX Design",
                            status: "Completed",
                            progress: 1.0,
                            color: AppColor.success,
                          ),

                          SizedBox(height: 12),

                          taskCard(
                            title: "Develop Dashboard",
                            category: "Development",
                            status: "In Progress",
                            progress: 0.6,
                            color: AppColor.primary,
                          ),

                          SizedBox(height: 12),

                          taskCard(
                            title: "Create Documentation",
                            category: "Documentation",
                            status: "Pending",
                            progress: 0.2,
                            color: AppColor.warning,
                          ),
                        ],
                      ),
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

// STATISTICS CARD
class statCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const statCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColor.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 23,
            ),
          ),

          SizedBox(height: 18),

          Text(
            value,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppColor.primaryText,
            ),
          ),

          SizedBox(height: 5),

          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              color: AppColor.secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}

// TASK CARD
class taskCard extends StatelessWidget {
  final String title;
  final String category;
  final String status;
  final double progress;
  final Color color;

  const taskCard({
    super.key,
    required this.title,
    required this.category,
    required this.status,
    required this.progress,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColor.border),
      ),
      child: Row(
        children: [
          Icon(
            Icons.radio_button_unchecked,
            color: color,
            size: 22,
          ),

          SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primaryText,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  category,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColor.secondaryText,
                  ),
                ),

                SizedBox(height: 12),

                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: AppColor.border,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: 20),

          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
