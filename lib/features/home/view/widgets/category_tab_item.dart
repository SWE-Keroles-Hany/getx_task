import 'package:flutter/material.dart';
import 'package:getx_task/core/theme/app_theme.dart';

class CategoryTabItem extends StatelessWidget {
  const CategoryTabItem({super.key, required this.title, this.bgColor});
  final String title;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      margin: EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: bgColor,
      ),
      child: Center(
        child: Text(
          title,
          style: textTheme.labelSmall!.copyWith(color: AppTheme.black),
        ),
      ),
    );
  }
}
