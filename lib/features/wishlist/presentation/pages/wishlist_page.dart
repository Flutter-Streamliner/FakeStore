import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_text.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/logout_header.dart';
import '../../../../shared/widgets/product_image.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../cart/presentation/bloc/cart_event.dart';
import '../../../products/domain/entities/product.dart';
import '../bloc/wishlist_bloc.dart';
import '../bloc/wishlist_event.dart';
import '../bloc/wishlist_state.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            LogoutHeader(
              title: Text(AppText.wishlist, style: AppTextStyles.welcomeTitle()),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: BlocBuilder<WishlistBloc, WishlistState>(
                builder: (context, state) {
                  if (state.products.isEmpty) {
                    return Center(
                      child: Text(
                        AppText.wishlistEmpty,
                        style: AppTextStyles.urbanist(
                          fontSize: 16,
                          color: AppColors.hintText,
                        ),
                      ),
                    );
                  }
                  return ListView.separated(
                    itemCount: state.products.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) =>
                        _WishlistItemCard(product: state.products[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WishlistItemCard extends StatelessWidget {
  final Product product;

  const _WishlistItemCard({required this.product});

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
