import 'package:flutter/material.dart';
import 'package:tq_fake_store/core/theme/app_color.dart';
import 'package:tq_fake_store/domain/model/product.dart';
import 'package:tq_fake_store/domain/state/home_state.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key, required this.state, required this.products});

  final HomeState state;
  final List<Product>? products;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      controller: state.scrollController,
      itemCount: state.products!.length + 1,
      itemBuilder: (BuildContext context, int index) {
        if (index < state.products!.length) {
          return _ProductCard(products: products, index: index);
        } else {
          if (!state.hasMore) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 70, top: 10),
              child: Center(child: Text('Товаров больше нет')),
            );
          } else {
            return const Padding(
              padding: EdgeInsets.only(bottom: 90, top: 10),
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColor.buttonBackgroundColor,
                ),
              ),
            );
          }
        }
      },
    );
  }
}

class _ProductCard extends StatelessWidget {
  final int index;
  const _ProductCard({required this.index, required this.products});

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
                Image.network(products![index].image, width: 100, height: 100),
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
                          ElevatedButton(
                            onPressed: () {},
                            child: Row(
                              children: [
                                Text('Add to cart'),
                                SizedBox(width: 10),
                                Icon(Icons.shopping_bag),
                              ],
                            ),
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
