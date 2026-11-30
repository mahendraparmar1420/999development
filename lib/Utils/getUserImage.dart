/// File Name :getUserImage.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 26-Jan-2024
/// Purpose : Get User Selected Image with Crop and Compress
import 'dart:io';

import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:image_picker/image_picker.dart';

class ImageUtils {
  getImage({required ImageSource imageSource, required bool square}) async {
    try {
      // -------- Image Picker ----------
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile =
          await picker.pickImage(source: imageSource, imageQuality: 80);
      File file = File(pickedFile!.path);
      File compressedImage = await FlutterNativeImage.compressImage(file.path, quality:  50, percentage: 100);
      return compressedImage;
    } catch (e) {
      print(e);
      return File("");
    }
  }
}
