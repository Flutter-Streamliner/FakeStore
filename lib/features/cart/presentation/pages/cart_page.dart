import 'package:fakestore/features/cart/presentation/widgets/cart_item_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_text.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/logout_header.dart';
import '../bloc/cart_bloc.dart';
import '../bloc/cart_state.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
            child: LogoutHeader(
              title: Text(AppText.cart, style: AppTextStyles.welcomeTitle()),
            ),
          ),
          const SizedBox(height: 54),
          Expanded(
            child: BlocBuilder<CartBloc, CartState>(
              builder: (context, state) {
                if (state.items.isEmpty) {
                  return Center(
                    child: Text(
                      AppText.cartEmpty,
                      style: AppTextStyles.urbanist(
                        fontSize: 16,
                        color: AppColors.hintText,
                      ),
                    ),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: state.items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 24),
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    return CartItemTile(key: ValueKey(item.product.id), item: item);
                  },
                );
              },
            ),
          ),
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              if (state.items.isEmpty) return const SizedBox();
              return Column(
                children: [
                  Container(
                    height: 1,
                    color: AppColors.borderLight,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(AppText.cartTotal,
                                style: AppTextStyles.cartTotalLabel()),
                            const SizedBox(height: 4),
                            Text(
                              '\$${state.totalPrice.toStringAsFixed(2)}',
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
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content:
                                          Text(AppText.checkoutComingSoon)),
                                );
                              },
                              style: AppButtonStyles.primary,
                              child: Text(AppText.checkout,
                                  style: AppTextStyles.buttonLabel()),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}