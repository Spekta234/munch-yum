import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:munch_yum/common/styles/spacing_styles.dart';
import 'package:munch_yum/features/authentication/controllers/login/forgot_password_controller.dart';
import 'package:munch_yum/features/authentication/screens/password_configuration/reset_password.dart';
import 'package:munch_yum/utils/constants/sizes.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/helpers/navigation_helpers.dart';
import '../../../../utils/validators/validation.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgotPasswordController());
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: MSpacingStyles.paddingWithAppBarHeight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(onPressed: () => mBack(), icon: Icon(Icons.close)),
                      ),
                      const SizedBox(height: MSizes.spaceBtwSections),
                      Text('Forgot password', style: Theme.of(context).textTheme.headlineMedium),
                      const SizedBox(height: MSizes.spaceBtwItems),
                      Text('Enter your email below and we will send you a password reset link'),
                      const SizedBox(height: MSizes.spaceBtwSections),
                      Form(
                        key: controller.forgotPasswordFormKey,
                        child: TextFormField(
                          controller: controller.email,
                          validator: (value) => MValidator.validateEmail(value),
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.mail_outlined),
                            hintText: 'Enter your email',
                            hintStyle: Theme.of(context).textTheme.labelLarge!.apply(color: Colors.grey),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.black),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.red),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.red),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: MSizes.spaceBtwItems),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Obx(
                    () => SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(disabledBackgroundColor: MColors.primary),
                      onPressed: controller.isLoading.value ? null : () => controller.sendPasswordResetEmail(),
                      child: controller.isLoading.value
                          ? SizedBox(height: 20, width: 20, child: const CircularProgressIndicator(color: Colors.white, strokeWidth: 2,))
                          : Text('Submit')
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
