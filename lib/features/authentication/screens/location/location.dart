import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:munch_yum/common/styles/spacing_styles.dart';
import 'package:munch_yum/features/authentication/controllers/location/location_controller.dart';
import 'package:munch_yum/features/authentication/screens/location/location_loader.dart';
import 'package:munch_yum/features/authentication/screens/login/widgets/heading_text.dart';
import 'package:munch_yum/features/authentication/screens/login/widgets/logo_avatar.dart';
import 'package:munch_yum/navigation_menu.dart';
import 'package:munch_yum/utils/constants/colors.dart';
import 'package:munch_yum/utils/constants/image_strings.dart';
import 'package:munch_yum/utils/constants/m_nigerian_states.dart';

import '../../../../data/models/location_model.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/navigation_helpers.dart';


class LocationScreen extends StatelessWidget {
  const LocationScreen({super.key, required this.showBackButton});

  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LocationController());
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(padding: MSpacingStyles.paddingWithAppBarHeight,
          child:
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // -- header --
              if (showBackButton)
                SizedBox(
                  height: 20,
                  width: 20,
                  child: IconButton(
                    onPressed: ()  => mBack(),
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                    icon: Icon(Icons.arrow_back_ios_new, size: 24, color: Colors.black),
                  ),
                ),
              const SizedBox(height: MSizes.md),
              const MHeadingText(
                title: 'Enter Location ', subtitle: 'Kindly choose a Munch Yum outlet near you.', showGuestButton: false,
              ),
              SizedBox(height: screenHeight * 0.10),

              // -- logo --
              const MLogoAvatar(image: MImages.location, showBorder: false, size: 35,),
              SizedBox(height: screenHeight * 0.06),

              // -- Dropdown fields --
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// State
                  Text('State'),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    isExpanded: true,
                    key: UniqueKey(),
                    value: null,
                    icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.grey,),
                    decoration: InputDecoration(
                      hintText: 'Select your state',
                      hintStyle: Theme.of(context).textTheme.labelSmall!.apply(color: Colors.grey),
                      contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 28,),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(28)),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                    items: MNigerianStates.all
                        .map((state) =>
                        DropdownMenuItem(value: state, child: Text(state),))
                        .toList(),

                    onChanged: (value) {
                      if (value != null) {
                        controller.selectedState.value = StateModel(id: '', name: value);
                        controller.fetchCities(value);
                      }
                    },

                  ),
                  SizedBox(height: screenHeight * 0.02),

                  /// City
                  Text('City'),
                  const SizedBox(height: 6),
                  Obx(
                    () => DropdownButtonFormField<CityModel?>(
                      isExpanded: true,
                      key: ValueKey(controller.allCities.length),
                      value: controller.selectedCity.value,
                      icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.grey,),
                      decoration: InputDecoration(
                        hintText: 'Select your city',
                        hintStyle: Theme.of(context).textTheme.labelSmall!.apply(color: Colors.grey),
                        contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 28,),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(28)),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                      items: controller.allCities.isEmpty ? [] : controller.allCities.map((city) => DropdownMenuItem(
                        value: city,
                        child: Text(city.name),
                      )).toList(),
                      onChanged: (CityModel? value) {
                        if (value != null) {
                          controller.selectedCity.value = value;
                          controller.fetchOutlets(controller.selectedState.value!.name, value.name);
                        }
                      },

                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),

                  /// Outlet
                  Text('Outlet'),
                  const SizedBox(height: 6),
                  Obx(
                    () => DropdownButtonFormField<OutletModel?>(
                      isExpanded: true,
                      key: ValueKey(controller.allOutlets.length),
                      value: controller.selectedOutlet.value,
                      icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.grey,),
                      decoration: InputDecoration(
                        hintText: 'Select outlet',
                        hintStyle: Theme.of(context).textTheme.labelSmall!.apply(color: Colors.grey),
                        contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 28,),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(28)),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                      items: controller.allOutlets.isEmpty ? [] : controller.allOutlets.map((outlet) => DropdownMenuItem(
                        value: outlet,
                        child: Text(outlet.name),
                      )).toList(),
                      onChanged: (OutletModel? value) {
                        if (value != null) {
                          controller.selectedOutlet.value = value;
                        }
                      },

                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),

                  /// Set location button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => controller.setLocation(),
                      child: Text(
                        'Set location',
                        style: Theme.of(context).textTheme.bodySmall!.apply(color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.17),

                  /// Contact Support
                  Center(
                    child: Text.rich(
                      TextSpan(
                        text: 'Contact support',
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          color: MColors.primary,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: MColors.primary,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = () {},
                      ),
                    ),
                  ),

                ],
              )


            ],
          ),
        ),
      ),
    );
  }
}

