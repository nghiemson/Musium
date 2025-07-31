import 'package:flutter/material.dart';
import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({
    Key? key,
    required this.onTap,
    required this.tabController,
    required this.index,
    required this.tabs,
    this.padding,
    this.indicatorColor  = MusiumColor.primary1
  }) : super(key: key);
  final CallbackInt onTap;
  final TabController tabController;
  final int index;
  final List<Widget> tabs;
  final EdgeInsetsGeometry? padding;
  final Color indicatorColor;


  @override
  Widget build(BuildContext context) {
    return Container(
    padding: padding,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TabBar(
        onTap: onTap,
        labelPadding: const EdgeInsets.all(4),
        indicatorColor: indicatorColor,
        indicatorWeight: 0.1,
        labelColor: MusiumColor.primary1,
        unselectedLabelColor: Colors.white,
        controller: tabController,
        tabs: tabs,
        dividerColor: Colors.transparent
      ),
    );
  }
}
