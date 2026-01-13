import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:getx_task/features/home/view/widgets/user_location.dart';
import 'package:getx_task/features/home/view/widgets/user_name.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //! name
            UserName(),
            SizedBox(height: 8),
            //! location
            UserLocation(),
            SizedBox(height: 5),
          ],
        ),
        Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset("assets/icons/fav_icon.svg", width: 25),
            SizedBox(width: 10),
            SvgPicture.asset("assets/icons/notification.svg", width: 25),
          ],
        ),
      ],
    );
  }
}
