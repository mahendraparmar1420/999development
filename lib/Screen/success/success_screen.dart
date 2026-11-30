import 'package:flutter/material.dart';

import '../../Constraints/color_constraint.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/image_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/backgroundImage.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          ///background image
          const BackgroundImage(src: ImageConstraint.bgLoginSignUp),
          Padding(
            padding: const EdgeInsets.only(top: 48.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ///logo
                AspectRatio(
                    aspectRatio: 6,
                    child: Image.asset(
                      ImageConstraint.logo,
                    )),
                WidgetSpace.verticalSpace(45),
                ///user name
                Text(
                  StringConstraint.drCustomer,
                  style: FontStyleConstraint.poppinsSemiBold19(
                      AppColors.whiteColor),
                ),
                WidgetSpace.verticalSpace(45),
                ///success gif
                AspectRatio(
                    aspectRatio: 2,
                    child: Image.asset(
                      ImageConstraint.logo,
                    )),
                WidgetSpace.verticalSpace(45),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
