// ignore_for_file: avoid_classes_with_only_static_members

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/primary_button.dart';
import 'package:musium/core/components/secondary_button.dart';
import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class CommonDialog {
  static void show(String content, {
    String? title,
    String? textFirst,
    String? textLast,
    Callback? onTap1,
    Callback? onTap2,
  }) {
    Get.dialog<dynamic>(CommonDialogBody(
      title: title,
      content: content,
      onTap1: onTap1,
      onTap2: onTap2,
      textFirst: textFirst,
      textLast: textLast,
    ));
  }
}

class CommonDialogBody extends StatelessWidget {
  const CommonDialogBody({
    Key? key,
    required this.content,
    this.textFirst,
    this.textLast,
    this.onTap1,
    this.onTap2,
    this.title,
  }) : super(key: key);
  final String? title;
  final String content;
  final String? textFirst;
  final String? textLast;
  final Callback? onTap1;
  final Callback? onTap2;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: MusiumColor.background2,
      insetAnimationDuration: const Duration(milliseconds: 245),
      elevation: 0,
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              children: [
                Text(
                  title ?? 'Thông báo',
                  style: MusiumStyle.bodySemiBold.textPrimary.white,
                ),
                const SizedBox(height: 10),
                Text(
                  content,
                  textAlign: TextAlign.center,
                  style: MusiumStyle.bodyRegular.textSecondary.white,
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (textLast != null)
              DualButton(
                label1: textFirst ?? 'Cancel',
                label2: textLast!,
                onTap1: onTap1,
                onTap2: onTap2,
              )
            else
              PrimaryButton(
                label: textFirst ?? 'Đóng',
                onPressed: onTap1 ?? Get.closeDialog<dynamic>,
              ),
          ],
        ),
      ),
    );
  }
}

class DualButton extends StatelessWidget {
  DualButton({
    Key? key,
    this.label1 = '',
    this.label2 = '',
    this.onTap1,
    this.onTap2,
  }) : super(key: key);
  final String label1;
  final String label2;

  final Callback? onTap1;
  final Callback? onTap2;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SecondaryButton(
            label: label1,
            onPressed: () async {
              Get.closeDialog<dynamic>();
              onTap1?.call();
            },
            labelStyle: const TextStyle(),
            borderColor: const Color(0xFFCDD3DD),
          ),
        ),
        const SizedBox(
          width: 12,
        ),
        Expanded(
          child: PrimaryButton(
            label: label2,
            onPressed: () async {
              Get.closeDialog<dynamic>();
              onTap2?.call();
            },
            bgColor: Colors.blue,
          ),
        ),
      ],
    );
  }
}
