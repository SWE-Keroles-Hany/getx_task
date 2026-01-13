import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:getx_task/features/home/controller/product_contoller.dart';
import 'package:getx_task/features/home/view/screens/home_screen.dart';

class FriutsScreen extends StatefulWidget {
  const FriutsScreen({super.key});
  static const String routeName = "/FriutsScreen";

  @override
  State<FriutsScreen> createState() => _FriutsScreenState();
}

class _FriutsScreenState extends State<FriutsScreen> {
  final controller = Get.put(ProductContoller());
  @override
  void initState() {
    super.initState();
    controller.getFriuts();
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
