import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class PrimaryButton extends StatelessWidget {
  PrimaryButton({
    Key? key,
    required this.label,
    this.prefixIcon,
    this.suffixIcon,
    required this.onPressed,
    this.isLoading = false,
    this.bgColor,
    this.textColor,
    this.prefixIconColor = Colors.white,
    this.suffixIconColor = Colors.white,
    this.isDisabled = false,
    this.hasBorder = false,
  }) : super(key: key);
  final String label;
  final String? prefixIcon;
  final String? suffixIcon;
  final Callback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final Color? bgColor;
  final Color? textColor;
  final Color prefixIconColor;
  final Color suffixIconColor;
  final bool hasBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: MusiumColor.primary3.withAlpha(100),
              spreadRadius: 0.1,
              blurRadius: 25,
            )
          ]
      ),
      child: TextButton(
        style: ButtonStyle(
          elevation: WidgetStateProperty.all(0),
          overlayColor:
          WidgetStateProperty.all(Colors.lightBlue),
          backgroundColor: WidgetStateProperty.all(
            isDisabled ? MusiumColor.neutral400 : (bgColor ?? MusiumColor.primary3),
          ),
          padding: WidgetStateProperty.all(EdgeInsets.zero),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              side: BorderSide(
                color: hasBorder ? Colors.yellowAccent : Colors.transparent,
              ),
              borderRadius: BorderRadius.circular(50),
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
            ? const CircleIndicatorWidget()
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (prefixIcon != null)
              PrefixWidget(
                prefixIcon: prefixIcon,
                iconColor: prefixIconColor,
              )
            else
              Container(),
            LabelWidget(
              label: label,
              textColor: textColor ?? Colors.white,
            ),
            if (suffixIcon != null)
              SuffixWidget(
                suffixIcon: suffixIcon,
                iconColor: prefixIconColor,
              )
            else
              Container(),
          ],
        ),
      ),
    );
  }
}

class PrefixWidget extends StatelessWidget {
  const PrefixWidget({
    Key? key,
    required this.prefixIcon,
    required this.iconColor,
  }) : super(key: key);

  final String? prefixIcon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      width: 24,
      margin: const EdgeInsets.only(right: 12),
      child: Center(
        child: SvgPicture.asset(
          prefixIcon!,
          fit: BoxFit.fill,
          height: 24,
          width: 24,
        ),
      ),
    );
  }
}

class SuffixWidget extends StatelessWidget {
  const SuffixWidget({
    Key? key,
    required this.suffixIcon,
    required this.iconColor,
  }) : super(key: key);

  final String? suffixIcon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      width: 20,
      margin: const EdgeInsets.only(left: 12),
      child: Center(
        child: SvgPicture.asset(
          suffixIcon!,
        ),
      ),
    );
  }
}

class LabelWidget extends StatelessWidget {
  const LabelWidget({
    Key? key,
    required this.label,
    required this.textColor,
  }) : super(key: key);

  final String label;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 28,
      child: Text(
        label,
        style: TextStyle(color: textColor, fontSize: 16),
      ),
    );
  }
}

class CircleIndicatorWidget extends StatelessWidget {
  const CircleIndicatorWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 18,
          height: 18,
          child: const Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
