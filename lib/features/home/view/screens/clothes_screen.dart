import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_task/features/home/controller/product_contoller.dart';
import 'package:getx_task/features/home/view/screens/home_screen.dart';

class ClothesScreen extends StatefulWidget {
  const ClothesScreen({super.key});
  static const String routeName = "/ClothesScreen";

  @override
  State<ClothesScreen> createState() => _ClothesScreenState();
}

class _ClothesScreenState extends State<ClothesScreen> {
  final controller = Get.put(ProductContoller());
  @override
  void initState() {
    super.initState();
    controller.getClothes();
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
          init: ProductContoller(),
          builder: (controller) =>
              Text(controller.page, style: textTheme.titleMedium),
        ),
      ),
    );
  }
}
