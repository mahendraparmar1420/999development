/// File Name :backgroundImage.dart
/// Created by: Jigar Bhakhar
/// Created Date : 09-Nov-2023
/// Purpose : show background image
import "package:flutter/material.dart";
class BackgroundImage extends StatelessWidget {
  const BackgroundImage({
    super.key,
    required this.src
  });

  final String src;

  @override
  Widget build(BuildContext context) {
    Size size =MediaQuery.of(context).size;
    return Image.asset(
      src,
      height: size.height,
      width: size.width,
      fit: BoxFit.fill,
    );
  }
}