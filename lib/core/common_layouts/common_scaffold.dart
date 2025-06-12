import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/app_bar_components.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/core/extensions/type_extensions.dart';
import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/features/app_controller.dart';

class CommonScaffold extends StatelessWidget {
  final AppBarOptions appBar;
  final Widget body;
  final String appBarTitle;
  final String? subAppBarTitle;
  final String searchBoxHintText;
  final bool searchBoxEnable;
  final bool enableBackButton;
  final Callback? onBack;
  final CallbackString? onSearchBoxType;
  final CallbackString? onSearchComplete;
  final double hBodyPadding;
  final Color bgColor;
  final double vBodyPadding;
  final Widget? fab;
  final Widget? action;
  final Widget? bottomNavigationBar;

  CommonScaffold({
    this.appBarTitle = '',
    this.searchBoxHintText = 'Tìm kiếm',
    this.hBodyPadding = 20,
    this.searchBoxEnable = false,
    this.enableBackButton = true,
    this.appBar = AppBarOptions.appBarWithTitle,
    this.onBack,
    this.onSearchBoxType,
    this.onSearchComplete,
    this.bgColor = Colors.pink,
    required this.body,
    this.vBodyPadding = 0,
    this.fab,
    this.action,
    this.bottomNavigationBar,
    this.subAppBarTitle,
  });

  final AppController appController = Get.find();

  void dismissKeyboard({required BuildContext context}) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  @override
  Widget build(BuildContext context) {
    /// Global will pop scope prevent physical button from device

    return CustomGestureDetector(
      onTap: () => dismissKeyboard(context: context),
      child: WillPopScope(
        onWillPop: () async {
          // TODO: stop call api
          // appController.stopRequestApi();
          if (EasyLoading.isShow) {
            await EasyLoading.dismiss();

            return false;
          }

          Get.closeAllSnackbars();

          onBack?.call();

          return onBack == null;
        },
        child: Scaffold(
          backgroundColor: bgColor,
          extendBodyBehindAppBar: true,
          extendBody: true,
          bottomNavigationBar: bottomNavigationBar,
          appBar: AppBarCustom(
            searchBoxEnable: searchBoxEnable,
            searchBoxHintText: searchBoxHintText,
            appBarTitle: appBarTitle,
            subAppBarTitle: subAppBarTitle,
            action: action,
            enableBackButton: enableBackButton,
            onBack: onBack,
            onSearchComplete: onSearchComplete,
            onSearchBoxType: onSearchBoxType,
            controller: TextEditingController(),
          ),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: hBodyPadding,
                vertical: vBodyPadding,
              ),
              child: body,
            ),
          ),
          floatingActionButton: fab,
        ),
      ),
    );
  }
}
