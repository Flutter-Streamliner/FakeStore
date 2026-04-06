import 'package:fakestore/core/constants/app_assets.dart';
import 'package:fakestore/core/theme/app_theme.dart';
import 'package:fakestore/features/cart/domain/entities/cart_item.dart';
import 'package:fakestore/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:fakestore/features/cart/presentation/bloc/cart_event.dart';
import 'package:fakestore/features/cart/presentation/widgets/quantity_selector.dart';
import 'package:fakestore/shared/widgets/product_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show ReadContext;
import 'package:flutter_svg/flutter_svg.dart';

class CartItemTile extends StatelessWidget {
  final CartItem item;

  const CartItemTile({super.key, required this.item});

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
                  QuantitySelector(item: item),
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
