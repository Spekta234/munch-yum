import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:munch_yum/common/texts/m_ctgy_title_text_with_icon.dart';
import 'package:munch_yum/common/texts/menu_price_text.dart';
import 'package:munch_yum/common/texts/menu_title_text.dart';
import 'package:munch_yum/common/widgets/bottomsheets/bottomsheets.dart';
import 'package:munch_yum/features/shop/controllers/cart_controller.dart';
import 'package:munch_yum/features/shop/models/cart_item_model.dart';
import 'package:munch_yum/utils/constants/sizes.dart';
import 'package:munch_yum/utils/snackbar/snack_bar.dart';

import '../../utils/constants/colors.dart';
import '../../utils/constants/image_strings.dart';
import '../images/m_rounded_image.dart';

class MCartItemCard extends StatelessWidget {
  const MCartItemCard({super.key, required this.cartItem});

  final CartItemModel cartItem;

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          /// Content
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 90),
            child: Padding(
              padding: EdgeInsets.only(
                right: MSizes.sm,
                left: 120 + MSizes.sm,
                top: MSizes.xs,
                bottom: MSizes.xs,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Title and Delete
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: MMenuTitleText(title: cartItem.title, smallSize: true),
                      ),
                      SizedBox(
                        height: 20,
                        width: 20,
                        child: IconButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              showDragHandle: false,
                              isScrollControlled: true,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                              ),
                              builder: (context) =>
                                  MBottomSheet(
                                    title: 'Remove from cart',
                                    icon: Iconsax.shopping_cart5,
                                    subtitle1: 'You are about to remove',
                                    subtitle2: ' from\n your cart. Are you sure?',
                                    onCancelTap: () => Navigator.pop(context),
                                    onRemoveTap: () {
                                      controller.removeCartItem(cartItem.itemId);
                                      Navigator.pop(context);
                                      MSnackBar.customToast(message: 'Removed from cart');
                                    },
                                    removeText: 'Remove from cart',
                                    child: MMenuTitleText(title: cartItem.title, smallSize: true,),),
                            );
                          },
                          padding: EdgeInsets.zero,
                          constraints: BoxConstraints(),
                          icon: Icon(Iconsax.trash, size: 18, color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
            
                  //Category
                  Align(
                    alignment: Alignment.centerLeft,
                    child: MCtgyTitleTextWithIcon(title: cartItem.category ?? ''),
                  ),
            
                  const SizedBox(height: MSizes.sm,),
                  // price and quantity
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      runSpacing: 4,
                      children: [
                        Obx(() {
                          final price = cartItem.hasDiscount ? cartItem.discountPrice : cartItem.price;
                          final quantity = controller.getQuantity(cartItem.itemId);
            
                          return  MMenuPriceText(price: (price * quantity).toStringAsFixed(2));
                        }),
                        Obx(() {
                          final quantity = controller.getQuantity(cartItem.itemId);
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GestureDetector(
                                onTap: () => controller.decreaseQuantity(cartItem.itemId),
                                child: CircleAvatar(
                                  radius: 9,
                                  backgroundColor: Colors.grey.shade200,
                                  child: Icon(Icons.remove, color: Colors.black, size: 15),
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                '$quantity',
                                style: Theme.of(context).textTheme.labelSmall!.apply(color: Colors.black),
                              ),
            
                              SizedBox(width: 10),
                              GestureDetector(
                                onTap: () => controller.increaseQuantity(cartItem.itemId),
                                child: CircleAvatar(
                                  radius: 9,
                                  backgroundColor: MColors.primary,
                                  child: Icon(Icons.add, color: Colors.white, size: 15),
                                ),
                              ),
                            ],
                          );
                        },)
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          
          
          
          /// image
           Positioned(
             left: 0, top: 0, bottom: 0, width: 120,
             child: ClipRRect(
               borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
               child: MRoundedImage(
                 isNetworkImage: true,
                 imageUrl:cartItem.image ?? '',
                 margin: EdgeInsets.zero,
                 fit: BoxFit.cover,
                 applyImageRadius: false,
               ),
             ),
           ),

          
        ],
      ),
    );
  }
}
