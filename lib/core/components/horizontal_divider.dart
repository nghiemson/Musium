import 'package:flutter/material.dart';

class HorizontalDivider extends StatelessWidget {
  final Color? color;
  final double? height;
  final double? indent;
  final double? endIndent;

  const HorizontalDivider({
    Key? key,
    this.color,
    this.height,
    this.indent,
    this.endIndent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: height ?? 1,
      color: color ?? Colors.grey,
      thickness: height ?? 1,
      indent: indent,
      endIndent: endIndent,
    );
  }
}
