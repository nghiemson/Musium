import 'package:flutter/material.dart';

import 'package:musium/theme/gen/colors.gen.dart';

extension SavisStyle on TextStyle {
  // Text Style
  /// * [fontFamily] = Roboto-Bold
  static final TextStyle bold = const TextStyle(fontFamily: 'Roboto-Bold');

  /// * [fontFamily] = Roboto-Regular
  /// * [fontWeight] = FontWeight.w600
  static final TextStyle semiBold = const TextStyle(
    fontFamily: 'Roboto-Medium',
    fontWeight: FontWeight.w100,
  );

  /// [fontFamily] = Roboto-Regular
  static final TextStyle regular =
  const TextStyle(fontFamily: 'Roboto-Regular');

  /// [fontFamily] = Roboto-Medium
  static final TextStyle medium = const TextStyle(fontFamily: 'Roboto-Medium');

  static final TextStyle upper = const TextStyle(
    fontFamily: 'Roboto-Regular',
    fontWeight: FontWeight.w400,
  );

  /// [fontStyle] = FontStyle.italic
  TextStyle get italic => copyWith(fontStyle: FontStyle.italic);

  /// [decoration] = TextDecoration.underline
  TextStyle get underline => copyWith(decoration: TextDecoration.underline);

  /// [decoration] = TextDecoration.underline
  TextStyle get oneLine => copyWith(height: 1.2);

  // Text Style -> Display
  /// [fontSize] = 40 , [height] = 56 / 40
  TextStyle get display => copyWith(fontSize: 40, height: 56 / 40);

  /// [fontFamily] = Roboto-Regular , [fontSize] = 40 , [height] = 56 / 40
  static final TextStyle displayRegular = regular.display;

  /// [fontFamily] = Roboto-Bold , [fontSize] = 40 , [height] = 56 / 40
  static final TextStyle displayBold = bold.display;

  // Text Style -> Header
  /// [fontSize] = 30 , [height] = 44 / 30
  TextStyle get header => copyWith(fontSize: 30, height: 44 / 30);

  /// [fontFamily] = Roboto-Medium , [fontSize] = 30 , [height] = 44 / 30
  static final TextStyle headerMedium = medium.header;

  /// [fontFamily] = Roboto-Medium , [fontSize] = 30 , [height] = 44 / 30
  static final TextStyle headerRegular = regular.header;

  /// [fontFamily] = Roboto-Bold , [fontSize] = 30 , [height] = 44 / 30
  static final TextStyle headerBold = bold.header;

  // Text Style -> Title
  /// [fontSize] = 24 , [height] = 36 / 24
  TextStyle get title => copyWith(fontSize: 24, height: 36 / 24);

  /// [fontFamily] = Roboto-Regular , [fontSize] = 24 , [height] = 36 / 24
  static final TextStyle titleRegular = regular.title;

  /// [fontFamily] = Roboto-Bold , [fontSize] = 24 , [height] = 36 / 24
  static final TextStyle titleBold = bold.title;

  // Text Style -> Body
  /// [fontSize] = 16 , [height] = 20 / 16
  TextStyle get body => copyWith(fontSize: 16, height: 20 / 16);

  /// [fontFamily] = Roboto-Regular , [fontSize] = 16 , [height] = 20 / 16
  static final TextStyle bodyRegular = regular.body;

  /// [fontFamily] = Roboto-Medium , [fontSize] = 16 , [height] = 20 / 16
  static final TextStyle bodyMedium = medium.body;

  /// [fontFamily] = Roboto-Medium , [fontSize] = 16 , [height] = 20 / 16
  static final TextStyle bodySemiBold = semiBold.body;

  /// [fontFamily] = Roboto-Bold , [fontSize] = 16 , [height] = 20 / 16
  static final TextStyle bodyBold = bold.body;

  // Text Style -> Header
  /// [fontSize] = 24 , [height] = 32 / 24
  static final TextStyle h2 = const TextStyle(
    height: 32 / 24,
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );

  /// [fontSize] = 20 , [height] = 24 / 20
  static final TextStyle h3 = const TextStyle(
    height: 24 / 20,
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );

  // Text Style -> Paragraph
  /// [fontSize] = 16 , [height] = 24 / 16
  TextStyle get paragraph => copyWith(fontSize: 16, height: 24 / 16);

  /// [fontFamily] = Roboto-Regular , [fontSize] = 16 , [height] = 24 / 16
  static final TextStyle paragraphRegular = regular.paragraph;

  /// [fontFamily] = Roboto-Regular , [fontSize] = 14 , [height] = 24 / 14
  static final TextStyle paragraphRegularSmall = regular.copyWith(
    fontSize: 14,
    height: 24 / 14,
  );

  /// [fontFamily] = Roboto-Regular , [fontSize] = 14 , [height] = 24 / 14
  static final TextStyle paragraphSemiBoldSmall = semiBold.copyWith(
    fontSize: 14,
    height: 24 / 14,
  );

  /// [fontFamily] = Roboto-Medium , [fontSize] = 16 , [height] = 24 / 16
  static final TextStyle paragraphMedium = medium.paragraph;

  /// [fontFamily] = Roboto-Bold , [fontSize] = 16 , [height] = 24 / 16
  static final TextStyle paragraphBold = bold.paragraph;

  /// [fontFamily] = Roboto-Regular , [fontSize] = 16 , [height] = 24 / 16
  static final TextStyle paragraphSemiBold = semiBold.paragraph;

  // Text Style -> Caption
  /// [fontSize] = 12 , [height] = 18 / 12
  TextStyle get caption => copyWith(fontSize: 12, height: 18 / 12);

  /// [fontFamily] = Roboto-Regular , [fontSize] = 12 , [height] = 18 / 12
  static final TextStyle captionRegular = regular.caption;

  /// [fontFamily] = Roboto-Medium , [fontSize] = 12 , [height] = 18 / 12
  static final TextStyle captionMedium = medium.caption;

  ///[fontFamily] = Roboto-Bold , [fontSize] = 12 , [height] = 18 / 12
  static final TextStyle captionBold = bold.caption;

  // Text Style -> xSmall
  /// [fontSize] = 12 , [height] = 16 / 12
  TextStyle get xSmall => copyWith(fontSize: 12, height: 16 / 12);

  /// [fontFamily] = Roboto-Regular , [fontSize] = 12 , [height] = 16 / 12
  static final TextStyle xSmallRegular = regular.xSmall;

  /// [fontFamily] = Roboto-Medium , [fontSize] = 12 , [height] = 16 / 12
  static final TextStyle xSmallMedium = medium.xSmall;

  ///[fontFamily] = Roboto-Bold , [fontSize] = 12 , [height] = 16 / 12
  static final TextStyle xSmallSemiBold = semiBold.xSmall;

  ///[fontFamily] = Roboto-Bold , [fontSize] = 12 , [height] = 16 / 12
  static final TextStyle xSmallBold = bold.xSmall;

  // Text Style -> Over line
  /// [fontSize] = 10 , [height] = 16 / 10
  TextStyle get overLine => copyWith(fontSize: 10, height: 16 / 10);

  /// [fontFamily] = Roboto-Medium , [fontSize] = 10 , [height] = 16 / 10
  static final TextStyle overLineMedium = medium.overLine;

  /// [fontFamily] = Roboto-Medium , [fontSize] = 10 , [height] = 16 / 10
  static final TextStyle overLineSemiBold = semiBold.overLine;

  /// [fontFamily] = Roboto-Bold , [fontSize] = 10 , [height] = 16 / 10
  static final TextStyle overLineBold = bold.overLine;

  // Text Style -> Small
  /// [fontSize] = 14 , [height] = 21 / 14
  TextStyle get small => copyWith(fontSize: 14, height: 20 / 14);

  /// [fontFamily] = Roboto-Regular , [fontSize] = 14 , [height] = 20 / 14
  static final TextStyle smallRegular = regular.small;

  /// [fontFamily] = Roboto-Medium , [fontSize] = 14 , [height] = 20 / 14
  static final TextStyle smallMedium = medium.small;

  /// [fontFamily] = Roboto-Medium , [fontSize] = 14 , [height] = 20 / 14
  static final TextStyle smallSemiBold = semiBold.small;

  ///[fontFamily] = Roboto-Bold , [fontSize] = 14 , [height] = 20 / 14
  static final TextStyle smallBold = bold.small;

  ///[fontFamily] = Roboto-Regular , [fontSize] = 14 , [height] = 20 / 14
  static final TextStyle smallUpper = upper.small;

  // Text Style -> Small
  /// [fontSize] = 10 , [height] = 12 / 10
  TextStyle get tiny => copyWith(fontSize: 10, height: 12 / 10);

  /// [fontFamily] = Roboto-Regular , [fontSize] = 10 , [height] = 12 / 10
  static final TextStyle tinyRegular = regular.tiny;

  /// [fontFamily] = Roboto-Regular , [fontSize] = 10 , [height] = 12 / 10
  static final TextStyle tinySemiBold = semiBold.tiny;

  // Text Style -> Avatar
  ///[fontFamily] = Roboto-Medium, [fontSize] = 24,
  ///[fontWeight] = FontWeight.w700, [color] = SavisColor.white
  static final TextStyle superSize = const TextStyle(
    color: SavisColor.white,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    fontFamily: 'Roboto-Medium',
  );

  ///[fontFamily] = Roboto-Medium , [fontSize] = 16,
  ///[fontWeight] = FontWeight.w700, [color] = SavisColor.neutral500
  static final TextStyle big = const TextStyle(
    color: SavisColor.neutral500,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    fontFamily: 'Roboto-Medium',
  );

  ///[fontFamily] = Roboto-Medium , [fontSize] = 16,
  ///[fontWeight] = FontWeight.w700, [color] = SavisColor.neutral500
  static final TextStyle mediumAvatar = const TextStyle(
    color: SavisColor.neutral500,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    fontFamily: 'Roboto-Medium',
  );

  ///[fontFamily] = Roboto-Medium , [fontSize] = 8,
  ///[fontWeight] = FontWeight.w700, [color] = SavisColor.neutral500
  static final TextStyle smallAvatar = const TextStyle(
    color: SavisColor.neutral500,
    fontSize: 8,
    fontWeight: FontWeight.w700,
    fontFamily: 'Roboto-Medium',
  );
}

extension SavisFontWeight on TextStyle {
  ///[fontWeight] = 100
  TextStyle get w100 => copyWith(fontWeight: FontWeight.w100);

  ///[fontWeight] = 200
  TextStyle get w200 => copyWith(fontWeight: FontWeight.w200);

  ///[fontWeight] = 300
  TextStyle get w300 => copyWith(fontWeight: FontWeight.w300);

  ///[fontWeight] = 400
  TextStyle get w400 => copyWith(fontWeight: FontWeight.w400);

  ///[fontWeight] = 500
  TextStyle get w500 => copyWith(fontWeight: FontWeight.w500);

  ///[fontWeight] = 600
  TextStyle get w600 => copyWith(fontWeight: FontWeight.w600);

  ///[fontWeight] = 700
  TextStyle get w700 => copyWith(fontWeight: FontWeight.w700);

  ///[fontWeight] = 800
  TextStyle get w800 => copyWith(fontWeight: FontWeight.w800);

  ///[fontWeight] = 900
  TextStyle get w900 => copyWith(fontWeight: FontWeight.w900);
}

extension SavisFontColorNeutral on TextStyle {
  ///[color] = neutral000
  // TextStyle get neutral000 => copyWith(color: SavisColor.neutral000);

  ///[color] = neutral100
  TextStyle get neutral100 => copyWith(color: SavisColor.neutral100);

  ///[color] = neutral200
  TextStyle get neutral200 => copyWith(color: SavisColor.neutral200);

  ///[color] = neutral300
  TextStyle get neutral300 => copyWith(color: SavisColor.neutral300);

  ///[color] = neutral400
  TextStyle get neutral400 => copyWith(color: SavisColor.neutral400);

  ///[color] = neutral500
  TextStyle get neutral500 => copyWith(color: SavisColor.neutral500);

  ///[color] = neutral600
  TextStyle get neutral600 => copyWith(color: SavisColor.neutral600);

  ///[color] = neutral700
  TextStyle get neutral700 => copyWith(color: SavisColor.neutral700);

  ///[color] = neutral800
  TextStyle get neutral800 => copyWith(color: SavisColor.neutral800);

  ///[color] = neutral900
  TextStyle get neutral900 => copyWith(color: SavisColor.neutral900);
}

extension SavisFontColorPrimary on TextStyle {
  ///[color] = primary50
  TextStyle get primary50 => copyWith(color: SavisColor.primary50);

  ///[color] = primary75
  TextStyle get primary75 => copyWith(color: SavisColor.primary75);

  ///[color] = primary000
  // TextStyle get primary000 => copyWith(color: SavisColor.primary000);

  ///[color] = primary100
  TextStyle get primary100 => copyWith(color: SavisColor.primary100);

  ///[color] = primary200
  TextStyle get primary200 => copyWith(color: SavisColor.primary200);

  ///[color] = primary300
  TextStyle get primary300 => copyWith(color: SavisColor.primary300);

  ///[color] = primary400
  TextStyle get primary400 => copyWith(color: SavisColor.primary400);

  ///[color] = primary500
  TextStyle get primary500 => copyWith(color: SavisColor.primary500);

  ///[color] = primary600
  // TextStyle get primary600 => copyWith(color: SavisColor.primary600);

  ///[color] = primary700
  // TextStyle get primary700 => copyWith(color: SavisColor.primary700);
}

extension SavisFontColorError on TextStyle {
  ///[color] = error100
  TextStyle get error100 => copyWith(color: SavisColor.error100);

  ///[color] = error200
  // TextStyle get error200 => copyWith(color: SavisColor.error200);
}

extension SavisFontColorSuccess on TextStyle {
  ///[success100] = success100
  TextStyle get success100 => copyWith(color: SavisColor.success100);

  ///[success400] = success400
  // TextStyle get success400 => copyWith(color: SavisColor.success400);
}

extension SavisFontColorWarning on TextStyle {
  ///[warning300] = warning300
  TextStyle get warning300 => copyWith(color: SavisColor.warning300);

  ///[warning300] = warning400
  // TextStyle get warning400 => copyWith(color: SavisColor.warning400);
}

extension SavisFontColorNone on TextStyle {
  ///[color] = card
  TextStyle get black => copyWith(color: Colors.black);
  ///[white] = white
  TextStyle get white => copyWith(color: SavisColor.white);
  ///[textPrimary] = textPrimary
  TextStyle get textPrimary => copyWith(color: SavisColor.textPrimary);
  ///[textSecondary] = textSecondary
  TextStyle get textSecondary => copyWith(color: SavisColor.textSecondary);
}

