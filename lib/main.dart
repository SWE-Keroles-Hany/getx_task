import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_task/core/theme/app_theme.dart';
import 'package:getx_task/features/home/view/screens/animals_screen.dart';
import 'package:getx_task/features/home/view/screens/clothes_screen.dart';
import 'package:getx_task/features/home/view/screens/friuts_screen.dart';
import 'package:getx_task/features/home/view/screens/home_screen.dart';

void main() {
  runApp(const Task());
}

class Task extends StatelessWidget {
  const Task({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: [
        GetPage(name: HomeScreen.routeName, page: () => HomeScreen()),
        GetPage(name: ClothesScreen.routeName, page: () => ClothesScreen()),
        GetPage(name: AnimalsScreen.routeName, page: () => AnimalsScreen()),
        GetPage(name: FriutsScreen.routeName, page: () => FriutsScreen()),
      ],
      theme: AppTheme.theme,
      home: HomeScreen(),
    );
  }
}
