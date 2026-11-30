import 'package:flutter/material.dart';
import '../Constraints/color_constraint.dart';

class IndicatorDot extends StatelessWidget {
  const IndicatorDot({
    Key? key,
    required this.isActive,
  }) : super(key: key);
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 4,
      width: isActive ? 50 : 15,
      decoration: BoxDecoration(
        color: isActive ? AppColors.slideActiveColor : AppColors.borderColor,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
    );
  }
}
