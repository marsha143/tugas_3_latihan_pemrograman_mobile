import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/taks_controller.dart';

class TaksView extends GetView<TaksController> {
  const TaksView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TaksView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'TaksView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
