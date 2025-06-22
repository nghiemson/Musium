import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:musium/core/common_layouts/common_scaffold.dart';
import 'package:musium/core/components/primary_button.dart';
import 'package:musium/core/routes/app_routes.dart';
import 'package:musium/features/login/controller/login_controller.dart';
import 'package:musium/theme/app_text_style.dart';
import 'package:musium/theme/gen/assets.gen.dart';
import 'package:musium/theme/gen/colors.gen.dart';

class LoginWithSNSScreen extends GetView<LoginController> {
  const LoginWithSNSScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      hBodyPadding: 24,
      vBodyPadding: 24,
      bgColor: MusiumColor.black,
      enableBackButton: false,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Image.asset(Assets.imagesLauncherIcon.path, width: 150),
            ),
            const SizedBox(height: 20),
            Text(
              "Let's get you in",
              style: MusiumStyle.displayBold.white,
            ),
            const SizedBox(height: 20),
            LoginSNSItem(image: Assets.iconsGoogle.path, name: 'Google'),
            const SizedBox(height: 20),
            LoginSNSItem(image: Assets.iconsFacebook.path, name: 'Facebook'),
            const SizedBox(height: 20),
            LoginSNSItem(image: Assets.iconsApple.path, name: 'Apple'),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
              child: Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'or',
                      style: MusiumStyle.bodyBold.white,
                    ),
                  ),
                  const Expanded(
                    child: Divider(),
                  ),
                ],
              ),
            ),
            PrimaryButton(
              label: 'Login with a password',
              onPressed: () => Get.toNamed<dynamic>(AppRoutes.login_password_screen),
            ),
            const SizedBox(height: 20),
            RichText(
                text: TextSpan(
                    text: "Don't have an account? ",
                    style: MusiumStyle.bodyRegular.white,
                    children: [
                  TextSpan(
                    text: 'Sign up',
                    style: MusiumStyle.bodyBold.primary3,
                    recognizer: TapGestureRecognizer()..onTap = () => Get.toNamed<dynamic>(AppRoutes.signup_screen),
                  ),
                ]))
          ],
        ),
      ),
    );
  }
}

class LoginSNSItem extends StatelessWidget {
  const LoginSNSItem({
    super.key,
    required this.image,
    required this.name,
  });

  final String image;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: MusiumColor.background2,
        border: Border.all(
          color: Colors.white,
          width: 0.2,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            image,
            width: 33,
          ),
          const SizedBox(width: 16),
          Text(
            'Continue with $name',
            style: MusiumStyle.bodyBold.white,
          )
        ],
      ),
    );
  }
}
