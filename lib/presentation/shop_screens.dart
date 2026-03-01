import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tq_fake_store/core/theme/app_color.dart';
import 'package:tq_fake_store/domain/model/product.dart';
import 'package:tq_fake_store/domain/state/home_state.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({
    super.key,
    required this.state,
    required this.products,
    required this.controller,
  });
  final PageController controller;
  final HomeState state;
  final List<Product>? products;

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final scrollController = ScrollController();
  @override
  void initState() {
    scrollController.addListener(() {
      onScroll();
    });
    super.initState();
  }

  void onScroll() {
    if (widget.state.isLoading || !widget.state.hasMore) return;
    if (scrollController.position.extentAfter < 200) {
      widget.state.getProduct();
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, state, child) {
        return RefreshIndicator(
          strokeWidth: 5,
          color: AppColor.buttonBackgroundColor,
          backgroundColor: AppColor.backgroundColor,
          onRefresh: widget.state.refreshData,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16),
            controller: scrollController,
            itemCount: widget.state.products.length + 1,
            itemBuilder: (context, index) {
              if (widget.state.errorMessage != null) {
                return Center(child: Text(widget.state.errorMessage!));
              }

              if (widget.state.products.isEmpty) {
                return widget.state.isLoading
                    ? const SizedBox.shrink()
                    : const Center(child: Text('Товары не найдены'));
              }

              if (index < widget.state.products.length) {
                return _ProductCard(
                  controller: widget.controller,
                  products: widget.products,
                  index: index,
                  state: widget.state,
                );
              } else {
                return widget.state.hasMore
                    ? const Padding(
                        padding: EdgeInsets.only(bottom: 90, top: 10),
                        child: Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 5,
                            color: AppColor.buttonBackgroundColor,
                          ),
                        ),
                      )
                    : const Padding(
                        padding: EdgeInsets.only(bottom: 100, top: 10),
                        child: Center(child: Text('Товаров больше нет')),
                      );
              }
            },
          ),
        );
      },
    );
  }
}

class _ProductCard extends StatelessWidget {
  final int index;
  final HomeState state;
  final PageController controller;
  const _ProductCard({
    required this.index,
    required this.products,
    required this.state,
    required this.controller,
  });

  final List<Product>? products;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Row(
              children: [
                Image.network(
                  products![index].image,
                  width: 100,
                  height: 100,
                  errorBuilder: (context, error, stackTrace) {
                    return SizedBox(
                      width: 100,
                      height: 100,
                      child: Placeholder(),
                    );
                  },
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ProductTitle(product: products![index]),
                      SizedBox(height: 5),
                      _ProductDescription(product: products![index]),
                      SizedBox(height: 10),
                      _ProductCategory(product: products![index]),
                      Row(
                        children: [
                          _ProductPrice(product: products![index]),
                          Spacer(),
                          _AddCartButton(
                            controller: controller,
                            state: state,
                            products: products,
                            index: index,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AddCartButton extends StatelessWidget {
  const _AddCartButton({
    required this.state,
    required this.products,
    required this.index,
    required this.controller,
  });

  final HomeState state;
  final List<Product>? products;
  final int index;
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    final currentProduct = products![index];
    final isInCart = state.cartProducts.contains(products![index]);

    return ElevatedButton(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(
          isInCart
              ? AppColor.secondForegroundColor
              : AppColor.buttonBackgroundColor,
        ),
      ),
      onPressed: isInCart
          ? () => {
              state.tabNavBar(0),
              controller.animateToPage(
                0,
                duration: const Duration(microseconds: 300),
                curve: Curves.easeInOutBack,
              ),
            }
          : () => state.setCartProduct(currentProduct),
      child: Row(
        children: [
          Text(isInCart ? 'in cart' : 'Add to cart'),
          SizedBox(width: 10),
          Icon(isInCart ? Icons.shopping_basket : Icons.shopping_bag),
        ],
      ),
    );
  }
}

class _ProductPrice extends StatelessWidget {
  const _ProductPrice({required this.product});

  final Product? product;

  @override
  Widget build(BuildContext context) {
    return Text(
      '${product!.price} \$',
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}

class _ProductCategory extends StatelessWidget {
  const _ProductCategory({required this.product});

  final Product? product;

  @override
  Widget build(BuildContext context) {
    return Text(
      'category: ${product!.category}',
      style: TextStyle(fontSize: 16),
    );
  }
}

class _ProductDescription extends StatelessWidget {
  const _ProductDescription({required this.product});

  final Product? product;

  @override
  Widget build(BuildContext context) {
    return Text(
      product!.description,
      softWrap: true,
      style: TextStyle(fontSize: 16),
      maxLines: 2,
    );
  }
}

class _ProductTitle extends StatelessWidget {
  const _ProductTitle({required this.product});

  final Product? product;

  @override
  Widget build(BuildContext context) {
    return Text(
      product!.title,
      softWrap: true,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}
