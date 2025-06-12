import 'package:flutter/material.dart';

enum AppBarOptions {
  appBarWithTitle,
}

extension TextHeightCustem on Text {
  Text commonTextHeight() {
    return Text(
      data ?? '',
      key: key,
      style: style,
      softWrap: softWrap,
      strutStyle: strutStyle,
      semanticsLabel: semanticsLabel,
      overflow: overflow,
      maxLines: maxLines,
      locale: locale,
      textAlign: textAlign,
      textDirection: textDirection,
      textScaleFactor: textScaleFactor,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: const TextHeightBehavior(
        applyHeightToFirstAscent: false,
        leadingDistribution: TextLeadingDistribution.even,
      ),
    );
  }
}

extension SVGColor on Color {
  ColorFilter get svgColor => ColorFilter.mode(
    this,
    BlendMode.srcIn,
  );
}