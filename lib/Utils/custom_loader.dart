import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';

class CustomLoaderOld extends StatefulWidget {
  final double size;

  const CustomLoaderOld({Key? key, required this.size}) : super(key: key);

  @override
  _State createState() => _State();
}

class _State extends State<CustomLoaderOld> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return LoadingAnimationWidget.fallingDot(
      color: AppColors.slideActiveColor,
      size: size.width * 0.10,
    );
  }
}


class CustomLoader extends StatefulWidget {
  const CustomLoader({Key? key, this.size}) : super(key: key);
  final double? size;
  @override
  State<CustomLoader> createState() => _CustomLoaderState();
}

class _CustomLoaderState extends State<CustomLoader> {
  @override
  Widget build(BuildContext context) {
    return LoadingAnimationWidget.flickr(
      leftDotColor: AppColors.buttonColor, rightDotColor: AppColors.borderColor,
      // color: AppColors.buttonColor,
      size: widget.size ?? 60,
    );
  }
}
