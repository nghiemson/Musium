import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class MusiumItem extends StatelessWidget {
  const MusiumItem({
    super.key,
    required this.title,
    this.subtitle,
    required this.onTap,
    this.height,
    this.hasMenu = false,
    this.image,
  });

  final String? title;
  final String? subtitle;
  final Callback onTap;
  final double? height;
  final bool hasMenu;
  final String? image;

  @override
  Widget build(BuildContext context) {
    return CustomGestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 82,
        child: Row(
          children: [
            SizedBox(
              width: height ?? 82,
              height: height ?? 82,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: MusiumColor.white,
                ),
                child:
                    image != null ? CachedNetworkImage(imageUrl: image!) : null,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title ?? '',
                    style: MusiumStyle.bodyBold.white,
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: MusiumStyle.semiBold.textPrimary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            if (hasMenu)
              CustomGestureDetector(
                onTap: () => Get.toNamed(AppRoutes.menu_screen),
                child: const Icon(
                  Icons.more_vert,
                  color: Colors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
