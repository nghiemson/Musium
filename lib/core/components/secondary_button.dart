import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:musium/core/extensions/typedef.dart';

class SecondaryButton extends StatelessWidget {
  SecondaryButton({
    Key? key,
    required this.label,
    this.prefixIcon,
    this.suffixIcon,
    required this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.disableColor = Colors.lightBlue,
    this.enableColor = Colors.blue,
    this.bgColor = Colors.white,
    this.padding = EdgeInsets.zero,
    this.labelStyle,
    this.borderColor,
  }) : super(key: key);
  final String label;
  final String? prefixIcon;
  final String? suffixIcon;
  final Callback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final Color disableColor;
  final Color enableColor;
  final Color bgColor;
  final EdgeInsets padding;
  final TextStyle? labelStyle;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      child: TextButton(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(bgColor),
          padding: MaterialStateProperty.all(padding),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              side: BorderSide(color: borderColor ?? Colors.transparent),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        onPressed: () async {
          if (!isDisabled) {
            if (Get.isSnackbarOpen) {
              await Get.closeCurrentSnackbar();
            }

            onPressed?.call();
          }
        },
        child: isLoading
            ? Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 18,
              height: 18,
              child: const Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.orange,
                ),
              ),
            ),
          ],
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (prefixIcon != null)
              Container(
                height: 24,
                width: 24,
                margin: const EdgeInsets.only(right: 4),
                child: Center(
                  child: SvgPicture.asset(
                    prefixIcon!,
                    fit: BoxFit.fill,
                    height: 24,
                    width: 24,
                  ),
                ),
              ),
            Text(
              label,
              style: labelStyle ??
                  const TextStyle(),
            ),
            if (suffixIcon != null) const Spacer(),
            if (suffixIcon != null)
              Container(
                height: 20,
                width: 20,
                margin: const EdgeInsets.only(left: 12),
                child: Center(
                  child: SvgPicture.asset(suffixIcon!),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
