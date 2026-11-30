import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../Constraints/color_constraint.dart';
import '../Constraints/image_constraint.dart';

class ViewImage extends StatelessWidget {
  const ViewImage({
    Key? key,
    required this.url,
  }) : super(key: key);

  final String url;

  @override
  Widget build(BuildContext context) {
    /// Showing image
    return CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        fadeInCurve: Curves.bounceIn,

        /// in Loading State
        placeholder: (context, url) => const Center(
          child: CircularProgressIndicator(
                strokeCap: StrokeCap.round,
                backgroundColor: AppColors.slideActiveColor,
                color: AppColors.borderColor,
              ),
        ),

        /// in Error State
        errorWidget: (context, url, error) {
          try {
            return Image.asset(ImageConstraint.brokenImage);
          } catch (e) {
            return Image.asset(ImageConstraint.brokenImage);
          }
        });
  }
}
