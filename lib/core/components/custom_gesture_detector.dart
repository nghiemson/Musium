import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomGestureDetector extends StatelessWidget {
  const CustomGestureDetector({
    super.key,
    this.child,
    this.onTap,
    this.onTapDown,
    this.onLongPress,
    this.onVerticalDragEnd,
    this.onVerticalDragUpdate,
  });

  final Widget? child;
  final FutureOr<void> Function()? onTap;
  final void Function()? onLongPress;
  final void Function(TapDownDetails)? onTapDown;
  final void Function(DragEndDetails)? onVerticalDragEnd;
  final void Function(DragUpdateDetails)? onVerticalDragUpdate;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: onTapDown,
      behavior: HitTestBehavior.opaque,
      onLongPress: onLongPress,
      onTap: () async {
        if (Get.isSnackbarOpen) {
          await Get.closeCurrentSnackbar();
        }

        await onTap?.call();
      },
      onVerticalDragEnd: onVerticalDragEnd,
      onVerticalDragUpdate: onVerticalDragUpdate,
      child: child,
    );
  }
}
