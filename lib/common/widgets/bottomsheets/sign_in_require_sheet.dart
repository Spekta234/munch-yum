import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:munch_yum/features/authentication/screens/login/login.dart';
import 'package:munch_yum/features/authentication/screens/login/widgets/logo_avatar.dart';
import 'package:munch_yum/features/authentication/screens/signup/sign_up.dart';
import 'package:munch_yum/utils/constants/colors.dart';
import 'package:munch_yum/utils/constants/sizes.dart';

class SignInRequireSheet extends StatelessWidget {
  const SignInRequireSheet({super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(padding: EdgeInsets.only(
        top: MSizes.md,
        bottom: 50,
        left: MSizes.md,
        right: MSizes.md,
      ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: AlignmentGeometry.topRight,
              child: CircleAvatar(
                backgroundColor: MColors.secondary,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close),
                ),
              ),
            ),
            const SizedBox(height: MSizes.spaceBtwItems),
            MLogoAvatar(
              showBorder: false,
              size: 40,
              child: Icon(Iconsax.lock_15, size: 40, color: MColors.primary,),
            ),
            const SizedBox(height: MSizes.spaceBtwItems),
            Align(
              alignment: Alignment.center,
              child: Column(
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: MSizes.spaceBtwItems),
                  Text(
                    textAlign: TextAlign.center,
                    subtitle,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ],
              ),
            ),
            const SizedBox(height: MSizes.spaceBtwSections),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Get.offAll(() => LoginScreen());
                },
                child: Text('Login'),
              ),
            ),
            
            const SizedBox(height: MSizes.spaceBtwItems),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Get.offAll(() => SignUpScreen());
                },
                style: OutlinedButton.styleFrom(side: BorderSide.none, backgroundColor: MColors.grey),
                child: Text('Sign up'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
