import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:getx_task/core/theme/app_theme.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.all(8),
      // width: 167,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: BoxBorder.all(width: 1.7, color: Color(0xffEBEBEF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(20),
                child: Image.asset("assets/images/product_img.jpg", width: 151),
              ),
              Positioned(
                top: 0,
                left: 5,
                child: SvgPicture.asset("assets/icons/fav_product.svg"),
              ),
              Positioned(
                bottom: 0,
                left: 5,
                child: SvgPicture.asset("assets/icons/fav_product.svg"),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "Classic Burger",
            style: textTheme.labelMedium!.copyWith(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            "Fresh beef burger with cheese and veggies",
            style: textTheme.labelSmall!,
          ),
          Text(
            "\$12.99",
            style: textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
