import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/core/components/text_field_common.dart';
import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/theme/app_text_style.dart';

class AppBarCustom extends StatelessWidget implements PreferredSizeWidget {
  const AppBarCustom({
    Key? key,
    required this.searchBoxEnable,
    this.onSearchBoxType,
    this.onSearchComplete,
    required this.appBarTitle,
    this.enableBackButton = true,
    this.enableAction = true,
    this.onBack,
    required this.searchBoxHintText,
    required this.controller,
    this.action,
    this.subAppBarTitle,
  }) : super(key: key);

  final bool searchBoxEnable;
  final bool enableBackButton;
  final bool enableAction;
  final Widget? action;
  final CallbackString? onSearchBoxType;
  final CallbackString? onSearchComplete;
  final String appBarTitle;
  final String? subAppBarTitle;
  final String searchBoxHintText;
  final Callback? onBack;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: preferredSize.height,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Container(
                height: 47,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    if (enableBackButton)
                      CustomGestureDetector(
                        onTap: onBack ?? backDefault,
                        child: Container(
                          width: searchBoxEnable ? 48 : 70,
                          padding: const EdgeInsets.fromLTRB(0, 12, 0, 12),
                          alignment: Alignment.centerLeft,
                          child: const Icon(Icons.arrow_back_outlined, color: Colors.white, size: 30,),
                        ),
                      ),
                    Expanded(
                      child: _buildTitle(),
                    ),
                    if (enableBackButton && !searchBoxEnable)
                      Container(
                        width: 70,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        alignment: Alignment.centerRight,
                        child: action ?? const SizedBox.shrink(),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return searchBoxEnable
        ? Padding(
      padding: const EdgeInsets.only(right: 8),
      child: TextFieldCommon(
        height: 32,
        isCollapsed: true,
        hasClearText: true,
        clearTextColor: Colors.white,
        onChanged: onSearchBoxType,
        onSubmitted: onSearchComplete,
        hintText: searchBoxHintText,
        controller: controller,
        autofocus: searchBoxEnable,
        hintStyle: const TextStyle(),
        style: const TextStyle(),
        cursorColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 4),
        fillColor: Colors.transparent,
        prefixIcon: const Padding(
          padding: EdgeInsets.symmetric(vertical: 4),
          child: Icon(Icons.search),
        ),
      ),
    )
        : Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            appBarTitle,
            overflow: TextOverflow.ellipsis,
            style: MusiumStyle.smallSemiBold.white,
          ),
          if (subAppBarTitle != null)
            Text(
              subAppBarTitle ?? '',
              overflow: TextOverflow.ellipsis,
              style: MusiumStyle.xSmallBold.textPrimary,
            ),
        ],
      ),
    );
  }

  static void backDefault() => Get.back<dynamic>();

  @override
  Size get preferredSize => Size.fromHeight(48 + Get.mediaQuery.padding.top);
}
