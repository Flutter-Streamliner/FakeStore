import 'package:fakestore/features/products/presentation/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fakestore/core/constants/app_text.dart';
import 'package:fakestore/core/theme/app_theme.dart';
import 'package:fakestore/shared/widgets/logout_header.dart';
import 'package:fakestore/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:fakestore/features/auth/presentation/bloc/auth_state.dart';
import 'package:fakestore/features/products/presentation/bloc/product_list_bloc.dart';
import 'package:fakestore/features/products/presentation/bloc/product_list_event.dart';
import 'package:fakestore/features/products/presentation/bloc/product_list_state.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<ProductListBloc>().add(LoadMoreProducts());
    }
  }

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
              title: BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  final name = state is AuthAuthenticated
                      ? state.user.name
                      : AppText.defaultUsername;
                  return Text(
                    '${AppText.welcomePrefix}$name',
                    style: AppTextStyles.welcomeTitle(),
                  );
                },
              ),
            ),
            const SizedBox(height: 32),
            Text(AppText.appName, style: AppTextStyles.sectionTitle()),
            const SizedBox(height: 22),
            Expanded(
              child: BlocBuilder<ProductListBloc, ProductListState>(
                builder: (context, state) {
                  if (state is ProductListLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is ProductListError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(state.message),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () => context
                                .read<ProductListBloc>()
                                .add(LoadProducts()),
                            child: const Text(AppText.retry),
                          ),
                        ],
                      ),
                    );
                  }
                  if (state is ProductListLoaded) {
                    return ListView.separated(
                      controller: _scrollController,
                      itemCount:
                          state.products.length + (state.hasMore ? 1 : 0),
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        if (index >= state.products.length) {
                          return const Padding(
                            padding: EdgeInsets.all(16),
                            child:
                                Center(child: CircularProgressIndicator()),
                          );
                        }
                        final product = state.products[index];
                        return ProductCard(key: ValueKey(product.id), product: product);
                      },
                    );
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}