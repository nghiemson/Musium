import 'package:flutter/material.dart';
import 'package:musium/core/components/primary_button.dart';
import 'package:musium/core/components/secondary_button.dart';

import 'package:musium/core/extensions/typedef.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class DualBottomButton extends StatelessWidget {
  DualBottomButton({
    Key? key,
    this.label1 = '',
    this.label2 = '',
    required this.onTap1,
    required this.onTap2,
    this.isDisable = false,
    this.isDisableSaveButton = false,
  }) : super(key: key);

  final String label1;
  final String label2;
  final Callback onTap1;
  final Callback onTap2;
  final bool isDisable;
  final bool isDisableSaveButton;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          constraints: const BoxConstraints(maxWidth: 146),
          child: SecondaryButton(
            label: label1,
            onPressed: onTap1,
            bgColor: SavisColor.primary50,
            labelStyle: SavisStyle.bodySemiBold.primary300,
            isDisabled: isDisable,
          ),
        ),
        const SizedBox(
          width: 12,
        ),
        Expanded(
          child: PrimaryButton(
            label: label2,
            onPressed: onTap2,
            isDisabled: isDisableSaveButton || isDisable,
          ),
        ),
      ],
    );
  }
}
