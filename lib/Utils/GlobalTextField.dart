/*
/// File Name : GlobalTextField.dart
/// Created by: Jigar Bhakhar
/// Created Date : 09-Nov-2023
/// Purpose : Global TextField
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../Constraints/color_constraint.dart';
import '../Constraints/componet_constraint.dart';
import '../Constraints/font_style_constraint.dart';

class GlobalTextField extends StatefulWidget {
  const GlobalTextField({
    Key? key,
    required this.controller,
    this.maxLength,
    this.maxLine,
    required this.textInputType,
    required this.validate,
    this.inputFormatters,
    this.prefix,
    this.prefixIcon,
    this.suffix,
    this.suffixIcon,
    this.onTap,
    this.onFieldSubmitted,
    this.readonly = false,
    this.autofocus = false,
    this.isDense = true,
  }) : super(key: key);

  final TextEditingController controller;
  final FormFieldValidator<String> validate;
  final int? maxLength;
  final TextInputType textInputType;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLine;
  final bool readonly;
  final bool isDense;
  final bool autofocus;
  final Widget? prefix;
  final Widget? suffix;
  final Widget? suffixIcon;
  final ValueChanged<String>? onFieldSubmitted;
  final Widget? prefixIcon;
  final GestureTapCallback? onTap;

  @override
  State<GlobalTextField> createState() => _GlobalTextFieldState();
}

class _GlobalTextFieldState extends State<GlobalTextField> {
  @override
  Widget build(BuildContext context) {
    return
      TextFormField(
      cursorColor: Colors.black,
      autofocus: widget.autofocus,
      keyboardType: widget.textInputType,
      controller: widget.controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      inputFormatters: widget.inputFormatters,
      maxLength: widget.maxLength,
      maxLines: widget.maxLine ?? 1,
      obscureText:
          widget.textInputType == TextInputType.visiblePassword ? true : false,
      style: FontStyleConstraint.poppinsRegular12(AppColors.blackColor),
      validator: widget.validate,
      onFieldSubmitted: widget.onFieldSubmitted,
      onChanged: (value) {
        RegExp alphaNumeric = RegExp(r'^[a-zA-Z0-9]');
        setState(() {
          if (widget.controller.text.isNotEmpty) {
            if (!alphaNumeric.hasMatch(widget.controller.text[0])) {
              widget.controller.text = widget.controller.text.substring(1);
            }
          }
        });
      },
      onTap: widget.onTap,
      readOnly: widget.readonly,
      decoration: InputDecoration(
        counter: const SizedBox.shrink(),
        contentPadding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
        isDense: widget.isDense,
        filled: true,
        fillColor: AppColors.whiteColor,
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
          borderRadius: BoxDecorationCustom.borderRadius6,
        ),
        prefix: widget.prefix,
        prefixIcon: widget.prefixIcon,
        suffix: widget.suffix,
        suffixIcon: widget.suffixIcon,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
          borderRadius: BoxDecorationCustom.borderRadius6,
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
          borderRadius: BoxDecorationCustom.borderRadius6,
        ),
        errorStyle: FontStyleConstraint.poppinsRegular12(AppColors.blackColor),
      ),
    );
  }
}
*/
import 'package:flutter/material.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import '../../Constraints/font_style_constraint.dart';

class GlobalTextField extends StatelessWidget {
  final TextEditingController controller;
  final TextInputType textInputType;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final Widget? suffix;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;
  final String? labeltext;

  GlobalTextField({
    required this.controller,
    required this.textInputType,
    this.onChanged,
    this.validator,
    this.labeltext,
    this.suffix,
    this.prefixIcon,
    this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
      obscureText:
      textInputType == TextInputType.visiblePassword ? true : false,
      cursorColor: Colors.black,
      keyboardType: textInputType,
      controller: controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: FontStyleConstraint.montserratRegular12(AppColors.blackColor),
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        suffix: suffix,
        prefixIcon: prefixIcon,
        labelText: labeltext,
        counter: const SizedBox.shrink(),
        contentPadding: const EdgeInsets.fromLTRB(0, 10, 10, 10),
        filled: true,
        fillColor: AppColors.whiteColor,
        errorStyle: FontStyleConstraint.poppinsRegular12(AppColors.blackColor),
      ),
    );
  }
}
