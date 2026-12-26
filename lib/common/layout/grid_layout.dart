import 'package:flutter/material.dart';

import '../../../utils/constants/sizes.dart';

class MGridLayout extends StatelessWidget {
  const
  MGridLayout({
    super.key,
    required this.itemCount,
    this.mainAxisExtent = 239,
    required this.itemBuilder,
  });

  final int itemCount;
  final double? mainAxisExtent;
  final Widget? Function(BuildContext, int) itemBuilder;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1.0).clamp(1.0, 1.5);
    return GridView.builder(
      itemCount: itemCount,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: MSizes.gridViewSpacing,
        crossAxisSpacing: MSizes.gridViewSpacing,
        mainAxisExtent: mainAxisExtent == null ? null : mainAxisExtent! * scale,
        // childAspectRatio: 0.62
      ),
      itemBuilder: itemBuilder,
    );
  }
}
