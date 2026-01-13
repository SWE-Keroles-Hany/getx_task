import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:getx_task/core/theme/app_theme.dart';

class SearchField extends StatefulWidget {
  const SearchField({super.key});

  @override
  State<SearchField> createState() => _SearchTextFormState();
}

class _SearchTextFormState extends State<SearchField> {
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return TextField(
      controller: controller,
      cursorColor: AppTheme.gray700,
      cursorRadius: Radius.circular(2),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(12),

        hint: Text(
          "Search For Food",
          style: textTheme.labelMedium!.copyWith(
            fontWeight: FontWeight.w500,
            color: AppTheme.navyGray,
          ),
        ),
        prefixIcon: Padding(
          padding: EdgeInsets.only(left: 16, right: 8),
          child: SvgPicture.asset(
            "assets/icons/search-normal.svg",
            // fit: BoxFit.cover,
            // width: 20,
          ),
        ),
        enabled: true,
        enabledBorder: border(),
        focusedBorder: border(),
        border: border(),
      ),
    );
  }

  OutlineInputBorder border() {
    return OutlineInputBorder(
      borderSide: BorderSide(width: 1.7, color: Color(0xffE5E8F4)),
      borderRadius: BorderRadius.circular(14),
    );
  }
}
