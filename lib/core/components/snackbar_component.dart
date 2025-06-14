import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class _SnackBarCommon extends StatelessWidget {
  const _SnackBarCommon({
    required this.content,
    this.prefixIcon,
    this.mainButton,
  });

  final String content;
  final Widget? prefixIcon;
  final Widget? mainButton;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        color: MusiumColor.black.withOpacity(0.75),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          children: [
            SizedBox.square(
              // dimension: 24,
              child: prefixIcon ?? const SizedBox.shrink(),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                content,
                style: MusiumStyle.bodyRegular.white.oneLine,
              ),
            ),
            mainButton ?? const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}

mixin SnackBarComponent {
  static final animationDuration = const Duration(milliseconds: 100);
  static final animation = const Duration(seconds: 2);

  static Future<void> showError(
      String content, {
        Callback? onDone,
      }) async {
    Get.rawSnackbar(
      animationDuration: animationDuration,
      duration: animation,
      backgroundColor: Colors.transparent,
      messageText: _SnackBarCommon(
        content: content,
        prefixIcon: const Icon(Icons.cancel),
      ),
      snackbarStatus: (status) {
        if (status == SnackbarStatus.closed) {
          Future.delayed(animationDuration, onDone);
        }
      },
    );
  }

  static Future<void> showSuccess(
      String content, {
        Callback? onDone,
      }) async {
    Get.rawSnackbar(
      backgroundColor: Colors.transparent,
      animationDuration: animationDuration,
      duration: animation,
      messageText: _SnackBarCommon(
        content: content,
        prefixIcon: const Icon(Icons.check_circle),
      ),
      snackbarStatus: (status) async {
        if (status == SnackbarStatus.closed) {
          Future.delayed(animationDuration, onDone);
        }
      },
    );
  }
}
