import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/core/extensions/type_extensions.dart';
import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class RadioComponent extends StatelessWidget {
  const RadioComponent({
    super.key,
    required this.id,
    required this.name,
    required this.selected,
    required this.onSelected,
    this.disabled = false,
    this.hasPrefix = true,
    this.bgColor,
    this.padding = const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
  });

  final String id;
  final String name;
  final bool selected;
  final bool disabled;
  final bool hasPrefix;
  final Color? bgColor;
  final Callback onSelected;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return CustomGestureDetector(
      onTap: onSelected,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color:
          selected ? (bgColor ?? MusiumColor.primary5) : MusiumColor.neutral100,
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (hasPrefix)
            CustomGestureDetector(
              onTap: onSelected,
              child: RadioIcon(disabled: disabled, selected: selected),
            )
          else
            const SizedBox(),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: Text(
              name,
              style: MusiumStyle.paragraphRegular.small.neutral800.copyWith(
                overflow: TextOverflow.ellipsis,
              ),
            ).commonTextHeight(),
          ),
          if (!hasPrefix)
            CustomGestureDetector(
              onTap: onSelected,
              child: RadioIcon(disabled: disabled, selected: selected),
            )
          else
            const SizedBox(),
        ]),
      ),
    );
  }
}

class RadioIcon extends StatelessWidget {
  const RadioIcon({
    Key? key,
    required this.disabled,
    required this.selected,
  }) : super(key: key);

  final bool disabled;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      child: Center(
        child: SvgPicture.asset(
           selected
              ? Assets.iconsRadioSelected.path
              : Assets.iconsRadioDefault.path,
          colorFilter:
          (selected ? MusiumColor.primary3 : MusiumColor.neutral500).svgColor,
        ),
      ),
    );
  }
}