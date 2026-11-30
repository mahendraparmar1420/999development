/// File Name : componet_constraint.dart
/// Created by: Jigar Bhakhar
/// Created Date : 09-Nov-2023
/// Purpose : for all Element size defined
import 'package:flutter/material.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';


///All App Border Radius size
class BoxDecorationCustom {
  static final BorderRadius borderRadius6 = BorderRadius.circular(6);
  static final BorderRadius borderRadius4 = BorderRadius.circular(4);
  static final BorderRadius borderRadius16 = BorderRadius.circular(16);
  static final BorderRadius borderRadius10 = BorderRadius.circular(10);
  static final BorderRadius borderRadius8 = BorderRadius.circular(8);
}

class WidgetSpace {
  static verticalSpace(double size) {
    return SizedBox(
      height: size,
    );
  }

  static horizontalSpace(double size) {
    return SizedBox(
      width: size,
    );
  }
}

showToastMessage({required BuildContext context, required String text}) {
  return  showToast(text,
      context: context,
      animation: StyledToastAnimation.fade,
      reverseAnimation: StyledToastAnimation.sizeFade,
      axis: Axis.horizontal,
      backgroundColor: Colors.grey,
      position: StyledToastPosition.center,
      animDuration: Duration(milliseconds: 450),
      duration: Duration(seconds: 2),
      curve: Curves.linear,
      reverseCurve: Curves.linear);
}
