import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_text.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/logout_header.dart';
import '../../../../shared/widgets/product_image.dart';
import '../../domain/entities/cart_item.dart';
import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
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
                  itemBuilder: (context, index) =>
                      _CartItemTile(item: state.items[index]),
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

class _CartItemTile extends StatelessWidget {
  final CartItem item;

  const _CartItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(item.product.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        context.read<CartBloc>().add(RemoveFromCart(item.product.id));
      },
      background: Container(
        decoration: BoxDecoration(
          color: AppColors.deleteRed,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: SvgPicture.asset(
          AppAssets.delete,
          width: 24,
          height: 24,
          colorFilter:
              const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
        ),
      ),
      child: SizedBox(
        height: 69,
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: ProductImage(
                imageUrl: item.product.firstImage,
                width: 70,
                height: 70,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.product.title,
                    style: AppTextStyles.productTitle(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  _QuantitySelector(item: item),
                ],
              ),
            ),
            Text(
              '\$${item.totalPrice.toStringAsFixed(2)}',
              style: AppTextStyles.cartItemPrice(),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuantitySelector extends StatelessWidget {
  final CartItem item;

  const _QuantitySelector({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(6),
      ),
      child: IntrinsicHeight(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _cell(
              child: GestureDetector(
                onTap: () => context.read<CartBloc>().add(
                      UpdateCartItemQuantity(
                        productId: item.product.id,
                        quantity: item.quantity - 1,
                      ),
                    ),
                child: SvgPicture.asset(
                  AppAssets.minusCircle,
                  width: 18,
                  height: 18,
                ),
              ),
            ),
            Container(width: 1, color: AppColors.borderLight),
            _cell(
              child: Text(
                '${item.quantity}',
                style: AppTextStyles.urbanist(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBlack,
                ),
              ),
            ),
            Container(width: 1, color: AppColors.borderLight),
            _cell(
              child: GestureDetector(
                onTap: () => context.read<CartBloc>().add(
                      UpdateCartItemQuantity(
                        productId: item.product.id,
                        quantity: item.quantity + 1,
                      ),
                    ),
                child: SvgPicture.asset(
                  AppAssets.plusCircle,
                  width: 18,
                  height: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cell({required Widget child}) {
    return SizedBox(
      width: 44,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: child,
        ),
      ),
    );
  }
}
