import 'package:fakestore/features/wishlist/presentation/widgets/wishlist_item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fakestore/core/constants/app_text.dart';
import 'package:fakestore/core/theme/app_theme.dart';
import 'package:fakestore/shared/widgets/logout_header.dart';
import 'package:fakestore/features/wishlist/presentation/bloc/wishlist_bloc.dart';
import 'package:fakestore/features/wishlist/presentation/bloc/wishlist_state.dart';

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
                    itemBuilder: (context, index) {
                      final product = state.products[index];
                      return WishlistItemCard(key: ValueKey(product.id), product: product);
                    },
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