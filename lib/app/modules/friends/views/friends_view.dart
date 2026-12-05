
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taks_management_app/app/utils/style/AppColor.dart';
import 'package:taks_management_app/app/utils/widget/sidebar.dart';
import 'package:taks_management_app/app/utils/widget/header.dart';

import '../controllers/friends_controller.dart';

class FriendsView extends GetView<FriendsController> {
  const FriendsView({super.key});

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
                          'My Friends',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: AppColor.primaryText,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Connect and manage your friends.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColor.secondaryText,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // ADD FRIEND
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.person_add_alt_1),
                            label: const Text('Add Friend'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                vertical: 15,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        // FRIEND LIST
                        friendCard(
                          name: 'Andi Pratama',
                          email: 'andi@email.com',
                          color: Colors.blue,
                        ),

                        const SizedBox(height: 15),

                        friendCard(
                          name: 'Siti Rahma',
                          email: 'siti@email.com',
                          color: Colors.pink,
                        ),

                        const SizedBox(height: 15),

                        friendCard(
                          name: 'Budi Santoso',
                          email: 'budi@email.com',
                          color: Colors.orange,
                        ),

                        const SizedBox(height: 15),

                        friendCard(
                          name: 'Dina Amelia',
                          email: 'dina@email.com',
                          color: Colors.purple,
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

// FRIEND CARD
class friendCard extends StatelessWidget {
  final String name;
  final String email;
  final Color color;

  const friendCard({
    super.key,
    required this.name,
    required this.email,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColor.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: color.withOpacity(0.12),
            child: Icon(
              Icons.person,
              color: color,
              size: 28,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primaryText,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  email,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColor.secondaryText,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.check_circle,
            color: AppColor.success,
            size: 20,
          ),
        ],
      ),
    );
  }
}
