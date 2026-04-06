import 'package:fakestore/core/constants/app_assets.dart';
import 'package:fakestore/core/theme/app_theme.dart';
import 'package:fakestore/features/cart/domain/entities/cart_item.dart';
import 'package:fakestore/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:fakestore/features/cart/presentation/bloc/cart_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class QuantitySelector extends StatelessWidget {
  final CartItem item;

  const QuantitySelector({super.key, required this.item});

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
                onTap: () =>
                    context.read<CartBloc>().add(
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
                onTap: () =>
                    context.read<CartBloc>().add(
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