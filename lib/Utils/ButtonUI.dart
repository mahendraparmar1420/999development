/// File Name : ButtonUI.dart
/// Created by: Jigar Bhakhar
/// Created Date : 10-Nov-2023
/// Purpose : All Screen Button
import 'package:flutter/material.dart';

class ButtonUI extends StatelessWidget {
  const ButtonUI({
    Key? key,
    required this.width,
    required this.borderRadius,
    this.buttonName,
    required this.textStyle,
    this.borderColor,
    required this.buttonColor,
    this.onTap,
    this.padding,
    this.isIcon = false,
    this.isRightSideIcon = false,
    this.icon,
  }) : super(key: key);

  final double width;
  final BorderRadius borderRadius;
  final String? buttonName;
  final TextStyle textStyle;
  final Color? borderColor;
  final Color buttonColor;
  final GestureTapCallback? onTap;
  final bool isIcon;
  final bool isRightSideIcon;
  final Widget? icon;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        alignment: Alignment.center,
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          border: Border.all(color: borderColor ?? Colors.transparent),
          color: buttonColor,
        ),
        child:isIcon ? icon : isRightSideIcon ? Row(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  buttonName??"",
                  style: textStyle,
                ),
              ),
            ),
            icon!,
          ],
        ):Text(
          buttonName??"",
          style: textStyle,
        ),
      ),
    );
  }
}
