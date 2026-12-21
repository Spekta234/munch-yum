import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:munch_yum/common/styles/spacing_styles.dart';
import 'package:munch_yum/features/authentication/controllers/signup/signup_controller.dart';
import 'package:munch_yum/features/authentication/screens/login/widgets/logo_avatar.dart';
import 'package:munch_yum/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:munch_yum/utils/constants/sizes.dart';

import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/helpers/navigation_helpers.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(padding: MSpacingStyles.paddingWithAppBarHeight,
                child:  Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20,
                      width: 20,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        constraints: BoxConstraints(),
                        onPressed: () => mBack(),
                        icon: Icon(Icons.arrow_back_ios_new),
                      ),
                    ),
                    const SizedBox(height: MSizes.spaceBtwSections),
                    Text('Get Started', style: Theme.of(context).textTheme.headlineMedium,),
                    const SizedBox(height: MSizes.sm),
                    Text('Join us and enjoy a better food experience', style: Theme.of(context).textTheme.labelMedium,),
                    SizedBox(height: screenHeight * 0.03),
                    MLogoAvatar(image: MImages.loginLogo, showBorder: false,),
                    SizedBox(height: screenHeight * 0.03),
                    const SignupForm(),
                  ],
                ),
              ),
            ),
          ),

            /// Sign up button
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Obx(
                    () =>  SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => controller.isLoading.value? null : controller.signup(),
                    child: controller.isLoading.value
                        ? SizedBox(
                      height: 20,
                      width: 20,
                      child: const CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2),
                    )
                        : Text('Sign up'),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0, right: 16.0, left: 16.0),
              child: Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: 'By continuing, you agree to our ',
                    style: Theme.of(context).textTheme.labelSmall!.apply(color: Colors.grey),
                    children: [
                      TextSpan(
                        text: 'Terms & Conditions',
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = () {},
                      ),
                    ],
                  ),
                ),
              ),
            ),

          ],
        ),
      ));
  }
}
