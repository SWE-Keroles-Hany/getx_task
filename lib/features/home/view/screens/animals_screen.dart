import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:getx_task/features/home/controller/product_contoller.dart';
import 'package:getx_task/features/home/view/screens/home_screen.dart';

class AnimalsScreen extends StatefulWidget {
  const AnimalsScreen({super.key});
  static const String routeName = "/AnimalsScreen";

  @override
  State<AnimalsScreen> createState() => _AnimalsScreenState();
}

class _AnimalsScreenState extends State<AnimalsScreen> {
  final controller = Get.put(ProductContoller());
  @override
  void initState() {
    super.initState();
    controller.getAnimals();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.offNamed(HomeScreen.routeName),
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: GetBuilder<ProductContoller>(
          builder: (controller) =>
              Text(controller.page, style: textTheme.titleMedium),
        ),
      ),
    );
  }
}
