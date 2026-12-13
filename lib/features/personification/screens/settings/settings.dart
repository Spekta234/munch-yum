import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax/iconsax.dart';
import 'package:munch_yum/common/widgets/bottomsheets/re-auth_buttomsheet.dart';
import 'package:munch_yum/data/repositories/authentication_repository.dart';
import 'package:munch_yum/features/personification/controllers/profile_controller.dart';
import 'package:munch_yum/features/personification/screens/address/address.dart';
import 'package:munch_yum/features/personification/screens/address/enter_address.dart';
import 'package:munch_yum/features/personification/screens/loyalty/loyalty_program_screen.dart';
import 'package:munch_yum/features/personification/screens/profile/profile.dart';
import 'package:munch_yum/features/personification/screens/settings/widgets/settings_header.dart';
import 'package:munch_yum/features/personification/screens/settings/widgets/settings_sections.dart';
import 'package:munch_yum/features/personification/screens/support/support.dart';
import 'package:munch_yum/features/shop/controllers/home_controller.dart';
import 'package:munch_yum/features/shop/screens/checkout/payment_successful.dart';
import 'package:munch_yum/features/shop/screens/orders/orders_screen.dart';
import 'package:munch_yum/utils/constants/colors.dart';
import 'package:munch_yum/utils/helpers/helper_function.dart';
import 'package:munch_yum/utils/snackbar/snack_bar.dart';


import '../../../../navigation_menu.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/navigation_helpers.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
              right: MSizes.md,
              left: MSizes.md,
              top: MSizes.xs,
              bottom: MSizes.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => mBack(),
                  icon: Icon(Icons.arrow_back_ios_new),
                  iconSize: 24,
                  constraints: BoxConstraints(),
                ),
                Obx(
                  () => MSettingsHeader(
                    name: HomeController.instance.user.value.firstName,
                    phoneNumber: HomeController.instance.user.value.phoneNumber,
                  ),
                ),
                const SizedBox(height: MSizes.spaceBtwItems),
                Text(
                  'My Account',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: MSizes.spaceBtwItems),
                MSettingsSections(
                  icon: Iconsax.profile_2user5,
                  title: 'Profile',
                  onTap: ()=> MHelperFunctions.requireLogin(
                        () => Get.to(() => ProfileScreen()),
                    'Sign in to view and edit your profile information',
                    'Sign in to your account or sign up for a new account to view and edit your profile information',
                  ),
                ),
                const SizedBox(height: MSizes.lg),
                MSettingsSections(
                  icon: Iconsax.location5,
                  title: 'Address',
                  onTap: ()  => MHelperFunctions.requireLogin(
                        () => Get.to(() => const Address()),
                    'Sign in to manage addresses',
                    'You need an account to save and edit your delivery addresses.',
                  )
                ),
                const SizedBox(height: MSizes.lg),
                MSettingsSections(
                  icon: Iconsax.shopping_cart5,
                  title: 'My orders',
                  onTap: () => MHelperFunctions.requireLogin(
                        () => Get.to(() => OrdersScreen()),
                    'Sign in to view your order',
                    'Sign in to your account or sign up for a new account to view your orders',
                  )
                ),
                const SizedBox(height: MSizes.lg),
                MSettingsSections(
                  icon: Iconsax.discount_shape5,
                  title: 'Loyalty',
                  onTap: ()  =>  MHelperFunctions.requireLogin(
                        () => Get.to(() {
                          Get.offAll(() => const NavigationMenu());
                          NavigationController.instance.goToLoyalty();
                        }
                        ),
                    'Sign in to access the loyalty program',
                    'Sign in to your account or sign up for a new account to get started with the loyalty program',
                  ),
                ),
                const SizedBox(height: MSizes.spaceBtwSections),
                Text(
                  'More',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: MSizes.spaceBtwItems),
                MSettingsSections(
                  icon: Iconsax.messages5,
                  title: 'Support',
                  onTap: () {
                    Get.offAll(() => const NavigationMenu());
                    NavigationController.instance.goToSupport();
                  }
                ),
                const SizedBox(height: MSizes.lg),
                MSettingsSections(
                  icon: Iconsax.info_circle5,
                  title: 'About us',
                  onTap: () {},
                ),
                const SizedBox(height: MSizes.lg),
                MSettingsSections(
                  icon: Iconsax.document_text5,
                  title: 'Terms & Conditions',
                  onTap: () {},
                ),
                const SizedBox(height: MSizes.lg),
                MSettingsSections(
                  icon: Iconsax.logout5,
                  title: 'Logout',
                  onTap: () {
                    showDialog(context: context,
                        builder: (BuildContext context) {
                     return AlertDialog(
                       backgroundColor: Colors.white,
                       title: const Text('Logout'),
                       content: const Text('Are you sure you want to logout from your account?'),
                       actions: [
                         TextButton(
                           onPressed: () => Navigator.pop(context),
                           child: const Text('No', style: TextStyle(color: MColors.black )),
                         ),
                         TextButton(
                           onPressed: () async {
                             Navigator.pop(context);
                             try {
                               await AuthenticationRepository.instance.logout();
                             } catch (e) {
                               MSnackBar.errorSnackBar(title: 'Logout failed', message: e.toString());
                             }
                           },
                           child: const Text('Yes', style: TextStyle(color: MColors.primary)),
                         )
                       ],
                     );
                    }
                    );
                  },
                  showArrow: false,
                ),
                const SizedBox(height: MSizes.spaceBtwSections),
                MSettingsSections(
                  icon: Iconsax.close_circle5,
                  title: 'Delete Account',
                  onTap: () => ProfileController.instance.deleteAccount(context),
                  showArrow: false,
                  titleColor: MColors.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
