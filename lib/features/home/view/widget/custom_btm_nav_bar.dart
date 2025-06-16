import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/core/extensions/type_extensions.dart';
import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class CustomBtmNavBar extends StatelessWidget {
  const CustomBtmNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final CallbackInt onTap;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      elevation: 0,
      indicatorColor: Colors.transparent,
      backgroundColor: MusiumColor.background1,
      onDestinationSelected: onTap.call,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: [
        _buildBottomNavItem(Assets.iconsHome.path, 0, 'Home'),
        _buildBottomNavItem(Assets.iconsSearch.path, 1, 'Search'),
        _buildBottomNavItem(Assets.iconsLibrary.path, 2, 'Library'),
      ],
    );
  }

  NavigationDestination _buildBottomNavItem(
    String icon,
    int index,
    String title,
  ) {
    return NavigationDestination(
      label: title,
      icon: SvgPicture.asset(
        icon,
        colorFilter: currentIndex == index
            ? MusiumColor.primary3.svgColor
            : MusiumColor.white.svgColor,
      ),
    );
  }
}
