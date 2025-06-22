import 'package:flutter/material.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class BasicInfoWidget extends StatelessWidget {
  BasicInfoWidget({
    Key? key,
    required this.name,
    this.child,
  }) : super(key: key);

  final String name;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 17,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: MusiumColor.primary3,
                width: 2.5,
              ),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: child ??
                  Icon(
                    Icons.person,
                  ),
            ),
          ),
        ),
        const SizedBox(
          width: 8,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Welcome back!',
              style: MusiumStyle.smallSemiBold.white,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              name,
              style: MusiumStyle.xSmallSemiBold.neutral500,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ],
    );
  }
}
