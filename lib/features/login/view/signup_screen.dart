import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/core/components/custom_gesture_detector.dart';
import 'package:musium/core/components/primary_button.dart';
import 'package:musium/core/components/text_field_common.dart';
import 'package:musium/features/login/controller/login_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class SignUpScreen extends GetView<LoginController> {
  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      hBodyPadding: 24,
      vBodyPadding: 24,
      bgColor: MusiumColor.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Image.asset(Assets.imagesLauncherIcon.path, width: 150),
            ),
            Text(
              'Sign up for an account',
              style: MusiumStyle.titleBold.white,
            ),
            const SizedBox(height: 20),
            TextFieldCommon(
              prefixIcon: SvgPicture.asset(Assets.iconsEmail.path),
              controller: controller.emailController,
              label: 'Email',
              labelStyle: MusiumStyle.bodyRegular.white,
              fillColor: MusiumColor.background2,
              style: MusiumStyle.bodyRegular.white,
              borderColor: Colors.white,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 20),
            Obx(
                  () => TextFieldCommon(
                prefixIcon: SvgPicture.asset(Assets.iconsPassword.path),
                controller: controller.passwordController,
                label: 'Password',
                labelStyle: MusiumStyle.bodyRegular.white,
                fillColor: MusiumColor.background2,
                style: MusiumStyle.bodyRegular.white,
                borderColor: Colors.white,
                suffixIcon: CustomGestureDetector(
                  onTap: controller.changeObscureText,
                  child: SvgPicture.asset(
                    controller.obscureText.value
                        ? Assets.iconsShow.path
                        : Assets.iconsHide.path,
                  ),
                ),
                obscureText: controller.obscureText.value,
                textInputAction: TextInputAction.next,
              ),
            ),
            const SizedBox(height: 20),
            Obx(
                  () => TextFieldCommon(
                prefixIcon: SvgPicture.asset(Assets.iconsPassword.path),
                controller: controller.confirmPasswordController,
                label: 'Confirm Password',
                labelStyle: MusiumStyle.bodyRegular.white,
                fillColor: MusiumColor.background2,
                style: MusiumStyle.bodyRegular.white,
                borderColor: Colors.white,
                suffixIcon: CustomGestureDetector(
                  onTap: controller.changeConfirmObscureText,
                  child: SvgPicture.asset(
                    controller.confirmObscureText.value
                        ? Assets.iconsShow.path
                        : Assets.iconsHide.path,
                  ),
                ),
                obscureText: controller.confirmObscureText.value,
                textInputAction: TextInputAction.next,
              ),
            ),
            const SizedBox(height: 20),
            TextFieldCommon(
              prefixIcon: SvgPicture.asset(Assets.iconsUser.path),
              controller: controller.usernameController,
              label: 'Username',
              labelStyle: MusiumStyle.bodyRegular.white,
              fillColor: MusiumColor.background2,
              style: MusiumStyle.bodyRegular.white,
              borderColor: Colors.white,
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: 40),
            PrimaryButton(
              label: 'Sign Up',
              onPressed: controller.signUp,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
              child: Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'or continue with',
                      style: MusiumStyle.smallSemiBold.white,
                    ),
                  ),
                  const Expanded(
                    child: Divider(),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const SNSItem(),
                SNSItem(snsName: Assets.iconsFacebook.path),
                SNSItem(snsName: Assets.iconsApple.path),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Already have an account? ',
                  style: MusiumStyle.smallRegular.white,
                ),
                GestureDetector(
                  onTap: Get.back<dynamic>,
                  child: Text(
                    'Login',
                    style: MusiumStyle.smallSemiBold.primary3,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SNSItem extends StatelessWidget {
  const SNSItem({
    super.key,
    this.snsName,
  });

  final String? snsName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(
        snsName ?? Assets.iconsGoogle.path,
      ),
    );
  }
}
