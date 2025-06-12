import 'package:flutter/material.dart';

import 'package:musium/core/utils/constants.dart';

class Avatar extends StatelessWidget {
  const Avatar.custom({
    Key? key,
    this.size = AvatarSize.CUSTOM,
    required this.name,
    this.scheduleQuantity,
    this.textStyle,
  }) : super(key: key);

  const Avatar.superSize({
    Key? key,
    this.size = AvatarSize.SUPPER,
    required this.name,
    this.scheduleQuantity,
    this.textStyle,
  }) : super(key: key);

  const Avatar.big({
    Key? key,
    this.size = AvatarSize.BIG,
    required this.name,
    this.scheduleQuantity,
    this.textStyle,
  }) : super(key: key);

  const Avatar.medium({
    Key? key,
    this.size = AvatarSize.MEDIUM,
    required this.name,
    this.scheduleQuantity,
    this.textStyle,
  }) : super(key: key);

  const Avatar.small({
    Key? key,
    this.size = AvatarSize.SMALL,
    required this.name,
    this.scheduleQuantity,
    this.textStyle,
  }) : super(key: key);

  final AvatarSize size;
  final String name;
  final int? scheduleQuantity;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          width: _currentSize(size),
          height: _currentSize(size),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: _currentBorderWidth(size),
            ),
            color: Colors.white,
          ),
          child: Center(
            child: Text(
              _firstNameCharater(name),
              style: const TextStyle(),
              textAlign: TextAlign.center,
              // strutStyle: StrutStyle(height: 1.5),
              textHeightBehavior: const TextHeightBehavior(
                applyHeightToFirstAscent: false,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
          ),
        ),
      ],
    );
  }

  double _currentSize(AvatarSize size) {
    switch (size) {
      case AvatarSize.SUPPER:
        return 60;
      case AvatarSize.CUSTOM:
        return 32;
      case AvatarSize.BIG:
        return 40;
      case AvatarSize.MEDIUM:
        return 32;
      default:
        return 16;
    }
  }

  double _currentBorderWidth(AvatarSize size) {
    switch (size) {
      case AvatarSize.SUPPER:
        return 4;
      case AvatarSize.CUSTOM:
      case AvatarSize.BIG:
      case AvatarSize.MEDIUM:
        return 3;
      default:
        return 1;
    }
  }

  String _firstNameCharater(String name) {
    if (name.isNotEmpty) {
      if (!name.contains(' ')) {
        return name.characters.first;
      }

      return name[name.lastIndexOf(' ') + 1].toUpperCase();
    }

    return '';
  }
}
