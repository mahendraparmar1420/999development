import 'package:flutter/material.dart';

class GlobalTextSpan extends StatelessWidget {
  const GlobalTextSpan({
    super.key,
    required this.boldtext,
    required this.simpletext,
    required this.boldStyle,
    required this.simpleStyle,
  });
  final String boldtext;
  final String simpletext;
  final TextStyle boldStyle;
  final TextStyle simpleStyle;
  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: boldtext,
            style: boldStyle,
          ),
          TextSpan(text: simpletext, style: simpleStyle)
        ],
      ),
    );
  }
}
