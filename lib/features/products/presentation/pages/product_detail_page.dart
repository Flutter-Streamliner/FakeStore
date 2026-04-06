import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import 'package:fakestore/core/constants/app_assets.dart';
import 'package:fakestore/core/constants/app_text.dart';
import 'package:fakestore/core/theme/app_theme.dart';
import 'package:fakestore/shared/widgets/product_image.dart';
import 'package:fakestore/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:fakestore/features/cart/presentation/bloc/cart_event.dart';
import 'package:fakestore/features/wishlist/presentation/bloc/wishlist_bloc.dart';
import 'package:fakestore/features/wishlist/presentation/bloc/wishlist_event.dart';
import 'package:fakestore/features/wishlist/presentation/bloc/wishlist_state.dart';
import 'package:fakestore/features/products/domain/entities/product.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: SvgPicture.asset(
                      AppAssets.arrowLeft,
                      width: 24,
                      height: 24,
                    ),
                  ),
                  BlocBuilder<WishlistBloc, WishlistState>(
                    builder: (context, state) {
                      final isWishlisted =
                          state.isInWishlist(product.id);
                      return GestureDetector(
                        onTap: () => context
                            .read<WishlistBloc>()
                            .add(ToggleWishlistItem(product)),
                        child: SvgPicture.asset(
                          isWishlisted
                              ? AppAssets.heart
                              : AppAssets.wishlist,
                          width: 24,
                          height: 24,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: ProductImage(
                imageUrl: product.firstImage,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.fromLTRB(24, 24, 24, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.title,
                          style: AppTextStyles.detailTitle(),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product.categoryName,
                          style: AppTextStyles.detailCategory(),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product.description,
                          style: AppTextStyles.detailCategory(),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            SvgPicture.asset(
                              AppAssets.star,
                              width: 16,
                              height: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              product.rating.toStringAsFixed(2),
                              style: AppTextStyles.detailRating(),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              AppText.reviews(product.reviewCount),
                              style: AppTextStyles.detailReviews(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: const BoxDecoration(
                      color: AppColors.priceBarBackground,
                    ),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(AppText.price,
                                style: AppTextStyles.priceLabel()),
                            const SizedBox(height: 8),
                            Text(
                              '\$${product.price.toStringAsFixed(2)}',
                              style: AppTextStyles.priceValue(),
                            ),
                          ],
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                context
                                    .read<CartBloc>()
                                    .add(AddToCart(product));
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(AppText.addedToCart),
                                    duration: Duration(seconds: 1),
                                  ),
                                );
                              },
                              style: AppButtonStyles.primary,
                              child: Text(
                                AppText.addToCart,
                                style: AppTextStyles.buttonLabelWhite(),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
