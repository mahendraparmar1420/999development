import 'package:flutter/material.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Constraints/font_style_constraint.dart';

import '../Constraints/font_constraint.dart';

class CustomDropdownButton extends StatefulWidget {
  final List<String> items;
  final String initialValue;
  final Function(String?) onChanged;

  CustomDropdownButton({
    required this.items,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  _CustomDropdownButtonState createState() => _CustomDropdownButtonState();
}

class _CustomDropdownButtonState extends State<CustomDropdownButton> {
  late String selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.7,
      height: MediaQuery.of(context).size.height * 0.06,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 2),
        borderRadius: BorderRadius.circular(4),
        color: Colors.white.withOpacity(0.2),
      ),
      child: DropdownButtonFormField<String>(
        dropdownColor: Colors.white,
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.only(bottom: 12, left: 8, right: 8),
        ),
        icon: Icon(Icons.arrow_drop_down, color: Colors.white, size: 30),
        value: selectedValue,
        selectedItemBuilder: (BuildContext context) {
          return widget.items.map<Widget>((String value) {
            return Padding(
              padding: const EdgeInsets.only(top: 5.0),
              child: Text(value,
                  style: FontStyleConstraint.montserratRegular12(
                      AppColors.whiteColor,
                      fontWeight: FontWeight.w900)),
            );
          }).toList();
        },
        style: FontStyleConstraint.montserratRegular12(AppColors.blackColor,
            fontWeight: FontWeight.w900),
        onChanged: (value) {
          setState(() {
            selectedValue = value!;
            widget.onChanged(value);
          });
        },
        items: widget.items.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Container(
              color: Colors.transparent,
              child: Text(value,
                  style: FontStyleConstraint.montserratRegular12(
                      AppColors.blackColor,
                      fontWeight: FontWeight.w900)),
            ),
          );
        }).toList(),
      ),
    );
  }
}
