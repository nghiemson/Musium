import 'dart:async';

import 'package:get/get.dart';

typedef Callback = void Function();
typedef CallbackAsync = FutureOr<void> Function();
typedef CallbackString = void Function(String data);
typedef CallbackStringNullable = void Function(String? data);
typedef CallbackInt = void Function(int data);
typedef CallbackDouble = void Function(double data);
typedef CallbackObject<T> = void Function(T data);
typedef CallbackBoolean = void Function(bool data);
typedef CallbackDateTime = void Function(DateTime dateTime);
typedef CallbackDateRange = void Function(DateTime start, DateTime end);
typedef CallbackObjects = void Function(Object? data, int newValue, int index);
typedef CallbackDutyOnChanged = void Function(
    RxList<RxDouble> newValue,
    int index,
    );