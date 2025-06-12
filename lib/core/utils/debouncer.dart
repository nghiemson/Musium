import 'dart:async';
import 'dart:ui';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:musium/core/utils/logger_util.dart';

/// Class nay hỗ trợ việc làm mờ hành động

class DebouncerUtil {
  static bool _isLoading = false;

  static DebouncerUtil? _instance;

  factory DebouncerUtil() {
    _instance ??= DebouncerUtil._();
    _isLoading = false;

    return _instance!;
  }

  DebouncerUtil._();

  // START: anti spam
  static Future<void> debounceLoading(
    void Function() event, {
    bool useLoading = false,
  }) async {
    if (_isLoading) {
      logger.w('debounceLoading: $_isLoading');

      return;
    }

    _isLoading = true;
    if (useLoading && !EasyLoading.isShow) {
      await EasyLoading.show();
    }

    event.call();

    if (useLoading && EasyLoading.isShow) {
      await EasyLoading.dismiss(animation: false);
    }
    _isLoading = false;
  } // END: anti spam
}

class Debouncer {
  final int milliseconds;
  Timer? _timer;

  Debouncer({this.milliseconds = 500});

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }
}
