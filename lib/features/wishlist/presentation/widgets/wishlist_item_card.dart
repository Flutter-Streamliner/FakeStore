import 'package:fakestore/core/constants/app_assets.dart';
import 'package:fakestore/core/constants/app_text.dart';
import 'package:fakestore/core/theme/app_theme.dart';
import 'package:fakestore/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:fakestore/features/cart/presentation/bloc/cart_event.dart';
import 'package:fakestore/features/products/domain/entities/product.dart';
import 'package:fakestore/features/wishlist/presentation/bloc/wishlist_bloc.dart';
import 'package:fakestore/features/wishlist/presentation/bloc/wishlist_event.dart';
import 'package:fakestore/shared/widgets/product_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WishlistItemCard extends StatelessWidget {
  final Product product;

  const WishlistItemCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
            const EdgeInsets.only(left: 21, top: 20, bottom: 20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: ProductImage(
                imageUrl: product.firstImage,
                width: 70,
                height: 70,
              ),
            ),
          ),
          const SizedBox(width: 21),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 12, right: 16, bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          product.title,
                          style: AppTextStyles.wishlistTitle(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => context
                            .read<WishlistBloc>()
                            .add(ToggleWishlistItem(product)),
                        child: SvgPicture.asset(
                          AppAssets.heart,
                          width: 20,
                          height: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: AppTextStyles.wishlistPrice(),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<CartBloc>().add(AddToCart(product));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(AppText.addedToCart),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      style: AppButtonStyles.secondaryWhite,
                      child: Text(
                        AppText.addToCart,
                        style: AppTextStyles.wishlistButton(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
