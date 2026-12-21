import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:munch_yum/navigation_menu.dart';
import 'package:munch_yum/utils/constants/sizes.dart';

import '../../../../../utils/constants/colors.dart';

class MHeadingText extends StatelessWidget {
  const  MHeadingText({
    super.key, required this.title, this.name, required this.subtitle, required this.showGuestButton, this.onTap, this.hasSpace = false,
  });

  final String title;
  final String? name;
  final String subtitle;
  final bool showGuestButton;
  final VoidCallback? onTap;
  final bool hasSpace;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              text: title,
              style: Theme.of(context).textTheme.headlineSmall,
              children: [
                TextSpan(
                  text: name,
                  style: Theme.of(context).textTheme.headlineSmall!.apply(color: MColors.primary),
                ),
              ],
            ),
          ),
          if (showGuestButton)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onTap,
              child: Text(
                'View as guest',
                style: Theme.of(context).textTheme.labelSmall!.apply(
                  color: MColors.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: MColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
        if(hasSpace)
          SizedBox(height: MSizes.sm),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.labelLarge!.apply(color: Colors.grey.shade800),
        ),
      ],
    );
  }
}
