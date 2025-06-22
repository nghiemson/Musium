import 'package:flutter/material.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class ContinueListeningItem extends StatelessWidget {
  const ContinueListeningItem({super.key, required this.title, this.image});
  final String? image;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: MusiumColor.background2,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              image ?? Assets.imagesLauncherIcon.path,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: MusiumStyle.xSmallBold.white,
            ),
          )
        ],
      ),
    );
  }
}
