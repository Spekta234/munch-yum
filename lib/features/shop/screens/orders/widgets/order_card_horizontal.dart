import 'package:flutter/material.dart';
import 'package:munch_yum/features/shop/models/cart_item_model.dart';
import 'package:munch_yum/utils/constants/sizes.dart';

import '../../../../../common/images/m_rounded_image.dart';
import '../../../../../common/texts/menu_price_text.dart';
import '../../../../../common/texts/menu_title_text.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/image_strings.dart';


class MOrderCardHorizontal extends StatelessWidget {
  const MOrderCardHorizontal ({
    super.key, required this.item,
  });

  final CartItemModel item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(
            color: MColors.grey,
          ),
          borderRadius: BorderRadius.circular(16)
      ),
      child: Stack(
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 75),
            child: Padding(
              padding: EdgeInsets.only(left: 120 +5, right: 5, bottom: 5, top: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MMenuTitleText(title: item.title, smallSize: true,),
                  SizedBox(height: MSizes.xs),
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      runSpacing: 4,
                      children: [
                        MMenuPriceText(price: item.lineTotal.toStringAsFixed(0), ),
                          Text.rich(
                            TextSpan(
                                text: 'Qty: ',
                                style: Theme.of(context).textTheme.labelSmall,
                                children: [
                                  TextSpan(
                                    text: '${item.quantity}',
                                    style: Theme.of(context).textTheme.labelSmall,
                                  )
                                ]
                            ),
                          )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// Image
          Positioned(
            left: 0, top: 0, bottom: 0, width: 120,
            child: ClipRRect(
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                child: MRoundedImage(margin: EdgeInsets.zero,imageUrl: item.image ?? '', fit: BoxFit.cover, isNetworkImage: true,  applyImageRadius: false,)),
          ),
        ],
      ),
    );
  }
}