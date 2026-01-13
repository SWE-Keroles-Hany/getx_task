import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:getx_task/core/theme/app_theme.dart';
import 'package:getx_task/features/home/view/widgets/categories_tab.dart';
import 'package:getx_task/features/home/view/widgets/home_header.dart';
import 'package:getx_task/features/home/view/widgets/images_slider.dart';
import 'package:getx_task/features/home/view/widgets/search_field.dart';
import 'package:getx_task/features/home/view/widgets/user_location.dart';
import 'package:getx_task/features/home/view/widgets/user_name.dart';

import '../widgets/product_list.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "/HomeScreen";
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //! header
              HomeHeader(),
              SizedBox(height: 24),
              //! Search
              SearchField(),
              SizedBox(height: 12),
              CategoriesTab(),
              //! categories
              SizedBox(height: 12),
              ImagesSlider(),
              SizedBox(height: 8),
              Text(
                "Recommended products",
                style: textTheme.titleMedium!.copyWith(color: AppTheme.black),
              ),
              SizedBox(height: 8),
              //! Recommended products
              ProductList(),
              //! images..
            ],
          ),
        ),
      ),
    );
  }
}
