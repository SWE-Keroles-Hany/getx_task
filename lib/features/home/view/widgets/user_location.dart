import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class UserLocation extends StatelessWidget {
  const UserLocation({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        SvgPicture.asset("assets/icons/location.svg", width: 15),
        SizedBox(width: 5),
        Text("current location", style: textTheme.labelMedium),
        SizedBox(width: 5),
        SvgPicture.asset("assets/icons/arrow_down.svg", width: 20),
      ],
    );
  }
}
