import 'package:flutter/material.dart';
import 'package:tq_fake_store/domain/model/product.dart';
import 'package:tq_fake_store/domain/state/home_state.dart';

class CartScreen extends StatefulWidget {
  final HomeState state;
  const CartScreen({super.key, required this.state});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: AnimatedList(
          key: _listKey,
          padding: const EdgeInsets.only(bottom: 100, top: 10),
          initialItemCount: widget.state.cartProducts.length,
          itemBuilder:
              (BuildContext context, int index, Animation<double> animation) {
                if (index >= widget.state.cartProducts.length) {
                  return const SizedBox.shrink();
                }
                return SlideTransition(
                  position: animation.drive(
                    Tween(begin: Offset(1, 0), end: Offset.zero),
                  ),
                  child: _CartCard(
                    product: widget.state.cartProducts[index],
                    state: widget.state,
                    onRemove: () => removeProduct(index),
                  ),
                );
              },
        ),
      ),
    );
  }

  void removeProduct(int index) {
    final removedItem = widget.state.cartProducts[index];
    widget.state.deleteCartProduct(index);

    _listKey.currentState?.removeItem(
      index,
      (context, animation) => SlideTransition(
        position: animation.drive(Tween(begin: Offset(1, 0), end: Offset.zero)),
        child: _CartCard(
          product: removedItem,
          state: widget.state,
          onRemove: () {},
        ),
      ),
      duration: Duration(milliseconds: 300),
    );
  }
}

class _CartCard extends StatelessWidget {
  final Product product;
  final HomeState state;
  final VoidCallback onRemove;
  const _CartCard({
    required this.product,
    required this.state,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Row(
          children: [
            Image.network(
              product.image,
              width: 100,
              height: 100,
              errorBuilder: (context, error, stackTrace) {
                return SizedBox(
                  width: 100,
                  height: 100,
                  child: Placeholder());
              },
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ProductTitle(product: product),
                  SizedBox(height: 5),
                  _ProductDescription(product: product),
                  SizedBox(height: 10),
                  _ProductCategory(product: product),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(onPressed: onRemove, icon: Icon(Icons.delete)),
                      _ProductPrice(product: product),
                    ],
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
