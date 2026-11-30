/// File Name : font_style_constraint.dart
/// Created by: Jigar Bhakhar
/// Created Date : 09-Nov-2023
/// Purpose : for All Font Style Collection
import 'package:flutter/material.dart';
import '../Constraints/font_constraint.dart';

class FontStyleConstraint {
  ///Bold Font Style
  static TextStyle plusJakartaSansBold25(Color color) => TextStyle(
      fontFamily: FontConstraint.plusJakartaSansBold,
      fontSize: 25,
      color: color);

  ///SemiBold Font Style
  static TextStyle poppinsSemiBold19(Color color) => TextStyle(
      fontSize: 19, fontFamily: FontConstraint.poppinsSemiBold, color: color);

  static TextStyle poppinsSemiBold15(Color color) => TextStyle(
      fontSize: 15, fontFamily: FontConstraint.poppinsSemiBold, color: color);
  static TextStyle poppinsSemiBold12(Color color) => TextStyle(
      fontSize: 12, fontFamily: FontConstraint.poppinsSemiBold, color: color);
  static TextStyle poppinsSemiBold11(Color color) => TextStyle(
      fontSize: 11, fontFamily: FontConstraint.poppinsSemiBold, color: color);
  static TextStyle poppinsSemiBold9(Color color) => TextStyle(
      fontSize: 9, fontFamily: FontConstraint.poppinsSemiBold, color: color);

  static TextStyle poppinsSemiBold10(Color color) => TextStyle(
      fontSize: 10, fontFamily: FontConstraint.poppinsSemiBold, color: color);

  ///Medium Font Style
  static TextStyle poppinsMedium12(Color color) => TextStyle(
      fontSize: 12, fontFamily: FontConstraint.poppinsMedium, color: color);
  static TextStyle poppinsMedium18(Color color) => TextStyle(
      fontSize: 18, fontFamily: FontConstraint.poppinsMedium, color: color);
  static TextStyle poppinsMedium14(Color color) => TextStyle(
      fontSize: 14, fontFamily: FontConstraint.poppinsMedium, color: color);
  static TextStyle poppinsMedium8(Color color) => TextStyle(
      fontSize: 8, fontFamily: FontConstraint.poppinsMedium, color: color);
  static TextStyle poppinsMedium9(Color color) => TextStyle(
      fontSize: 9, fontFamily: FontConstraint.poppinsMedium, color: color);

  ///Regular Font style
  static TextStyle plusJakartaSansRegular10(Color color) => TextStyle(
      fontSize: 10,
      fontFamily: FontConstraint.plusJakartaSansRegular,
      color: color);

  static TextStyle poppinsRegular1275(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 12.75,
        fontFamily: FontConstraint.poppinsRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle poppinsRegular12(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 12,
        fontFamily: FontConstraint.poppinsRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle poppinsRegular13(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 13,
        fontFamily: FontConstraint.poppinsRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle poppinsRegular18(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 18,
        fontFamily: FontConstraint.poppinsRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle poppinsRegular15(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 15,
        fontFamily: FontConstraint.poppinsRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle poppinsRegular105(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 10.5,
        fontFamily: FontConstraint.poppinsRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle poppinsRegular10(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 10,
        fontFamily: FontConstraint.poppinsRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );
  static TextStyle poppinsRegular9(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 9,
        fontFamily: FontConstraint.poppinsRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  ///Montserrat

  ///Bold

  static TextStyle montserratBold19(Color color) => TextStyle(
      fontSize: 19, fontFamily: FontConstraint.montserratBold, color: color);
  static TextStyle montserratBold15(Color color) => TextStyle(
      fontSize: 15, fontFamily: FontConstraint.montserratBold, color: color);
  static TextStyle montserratBold12(Color color) => TextStyle(
      fontSize: 12, fontFamily: FontConstraint.montserratBold, color: color);
  static TextStyle montserratBold11(Color color) => TextStyle(
      fontSize: 11, fontFamily: FontConstraint.montserratBold, color: color);
  static TextStyle montserratBold9(Color color) => TextStyle(
      fontSize: 9, fontFamily: FontConstraint.montserratBold, color: color);

  ///Medium Font style

  static TextStyle montserratMedium1275(Color color) => TextStyle(
      fontSize: 12.75,
      fontFamily: FontConstraint.montserratMedium,
      color: color);

  static TextStyle montserratMedium12(Color color) => TextStyle(
      fontSize: 12, fontFamily: FontConstraint.montserratMedium, color: color);

  static TextStyle montserratMedium13(Color color) => TextStyle(
      fontSize: 13, fontFamily: FontConstraint.montserratMedium, color: color);

  static TextStyle montserratMedium15(Color color) => TextStyle(
      fontSize: 15, fontFamily: FontConstraint.montserratMedium, color: color);

  static TextStyle montserratMedium105(Color color) => TextStyle(
      fontSize: 10.5,
      fontFamily: FontConstraint.montserratMedium,
      color: color);

  static TextStyle montserratMedium10(Color color) => TextStyle(
      fontSize: 10, fontFamily: FontConstraint.montserratMedium, color: color);

  static TextStyle montserratMedium9(Color color) => TextStyle(
      fontSize: 9, fontFamily: FontConstraint.montserratMedium, color: color);

  ///Regular

  ///Regular Font style

  static TextStyle montserratRegular1275(Color color,
          {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 12.75,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle montserratRegular12(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 12,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle montserratRegular13(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 13,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle montserratRegular105(Color color,
          {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 10.5,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle montserratRegular10(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 10,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle montserratRegular11(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 11,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle montserratRegular7(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 7,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle montserratRegular9(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 9,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle montserratRegular19(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 19,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle montserratRegular15(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 15,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );
  static TextStyle montserratRegular16(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 16,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );
  static TextStyle montserratRegular17(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 17,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  static TextStyle montserratRegular14(Color color, {FontWeight? fontWeight}) =>
      TextStyle(
        fontSize: 14,
        fontFamily: FontConstraint.montserratRegular,
        color: color,
        fontWeight: fontWeight ?? FontWeight.normal,
      );

  ///Glory

  static TextStyle GiloryRegular19(Color color, FontWeight fontWeight) =>
      TextStyle(
          fontSize: 19,
          fontFamily: FontConstraint.gilroyRegular,
          color: color,
          fontWeight: fontWeight);

  static TextStyle GiloryRegular15(Color color, FontWeight fontWeight) =>
      TextStyle(
          fontSize: 15,
          fontFamily: FontConstraint.gilroyRegular,
          color: color,
          fontWeight: fontWeight);

  static TextStyle GiloryRegular12(
    Color color,
    FontWeight fontWeight,
  ) =>
      TextStyle(
          fontSize: 17,
          fontFamily: FontConstraint.gilroyRegular,
          color: color,
          fontWeight: fontWeight);
}
