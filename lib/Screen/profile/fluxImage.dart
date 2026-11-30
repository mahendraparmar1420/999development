import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

import '../../Utils/image_helper.dart';

class FluxImage extends StatelessWidget {
  final String imageUrl;

  final Alignment alignment;
  final bool useExtendedImage;

  const FluxImage({
    super.key,
    required this.imageUrl,
    this.alignment = Alignment.center,
    this.useExtendedImage = true,
  });

  static const kCacheImageWidth = 700;

  @override
  Widget build(BuildContext context) {
    if (imageUrl.contains('http')) {
      return ViewImage(
        url: imageUrl,
      );
    } else {
      return Image.file(File(imageUrl));
    }
  }
}
