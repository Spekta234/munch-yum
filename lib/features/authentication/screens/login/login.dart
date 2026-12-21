import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:munch_yum/common/styles/spacing_styles.dart';
import 'package:munch_yum/features/authentication/screens/login/widgets/heading_text.dart';
import 'package:munch_yum/features/authentication/screens/login/widgets/login_form.dart';
import 'package:munch_yum/features/authentication/screens/login/widgets/logo_avatar.dart';
import 'package:munch_yum/navigation_menu.dart';
import 'package:munch_yum/utils/constants/colors.dart';
import 'package:munch_yum/utils/constants/image_strings.dart';

import '../../controllers/login/login_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
        resizeToAvoidBottomInset: true,
      body:  SafeArea(
        child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: MSpacingStyles.paddingWithAppBarHeight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MHeadingText(
                      title: 'Welcome to ',
                      name: 'MUNCH YUM',
                      subtitle: 'login to your account',
                      showGuestButton: true,
                      onTap: () => Get.to(() => NavigationMenu()),
                    ),
                    SizedBox(height: screenHeight * 0.05),

                    const MLogoAvatar( image: MImages.loginLogo),
                    SizedBox(height: screenHeight * 0.04),

                    const LoginForm(),


                  ],
                ),
              ),
            ),
          ),

          /// Continue bottom

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Obx(
                  () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(disabledBackgroundColor: MColors.primary),
                  onPressed: controller.isLoading.value ? null : () => controller.emailAndPasswordSignIn(),
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2,)
                      : Text('Sign in'),
                ),
              ),
            ),
          ),
        ],
      ),
    )
    );
  }
}

