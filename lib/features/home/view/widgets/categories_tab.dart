import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_task/core/theme/app_theme.dart';
import 'package:getx_task/features/home/controller/product_contoller.dart';

import 'package:getx_task/features/home/view/widgets/category_tab_item.dart';

class CategoriesTab extends StatelessWidget {
  CategoriesTab({super.key});

  final categories = [
    CategoryTabItem(title: "Foods"),
    CategoryTabItem(title: "Clothes"),
    CategoryTabItem(title: "Friuts"),
    CategoryTabItem(title: "Animals"),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: GetX<ProductContoller>(
        init: ProductContoller(),
        builder: (controller) => Row(
          children: List.generate(
            categories.length,
            (index) => GestureDetector(
              onTap: () {
                controller.changeTab(index);
              },
              child: CategoryTabItem(
                bgColor: controller.selectedTab.value == index
                    ? AppTheme.primaryColor
                    : const Color.fromARGB(255, 206, 215, 227),
                title: categories[index].title,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
