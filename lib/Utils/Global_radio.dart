import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Constraints/color_constraint.dart';
import '../Constraints/componet_constraint.dart';
import '../Constraints/font_style_constraint.dart';

class CustomRadioListTile extends StatelessWidget {
  const CustomRadioListTile({
    Key? key,
    required this.title,
    required this.price,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  }) : super(key: key);

  final String title;
  final String price;
  final String value;
  final String groupValue;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return RadioListTile(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: FontStyleConstraint.montserratRegular13(
                AppColors.textSpanMain,
                fontWeight: FontWeight.w600),
          ),
          WidgetSpace.verticalSpace(5),
          Text(price,
              style: FontStyleConstraint.montserratRegular13(AppColors.c848484,
                  fontWeight: FontWeight.w400)),
        ],
      ),
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
    );
  }
}
