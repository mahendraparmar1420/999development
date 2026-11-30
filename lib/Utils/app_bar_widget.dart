import 'package:flutter/material.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';

import '../Constraints/font_constraint.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({
    Key? key,
    required this.appName,
    this.onTap,
    this.icon,
  }) : super(key: key);
  final String appName;
  final GestureTapCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return AppBar(
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: Colors.black26),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(13),
        ),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      leading: InkWell(
        onTap: onTap,
        child: Icon(
          icon,
          color: AppColors.slideActiveColor,
          size: size.height * 0.04,
        ),
      ),
      title: Text(
        appName,
        style: const TextStyle(
            fontSize: 19,
            color: AppColors.blackColor,
            fontFamily: FontConstraint.poppinsRegular,
            fontWeight: FontWeight.w800),
      ),
      centerTitle: true,
    );
  }
}
