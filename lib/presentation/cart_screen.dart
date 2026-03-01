import 'package:flutter/material.dart';
import 'package:tq_fake_store/domain/model/product.dart';
import 'package:tq_fake_store/domain/state/home_state.dart';

class CartScreen extends StatelessWidget {
  final HomeState state;
  const CartScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 100, top: 10),
          itemCount: state.cartProducts.length,
          itemBuilder: (BuildContext context, int index) {
            return _CartCard(index: index, state: state);
          },
        ),
      ),
    );
  }
}

class _CartCard extends StatelessWidget {
  final int index;
  final HomeState state;
  const _CartCard({required this.index, required this.state});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Row(
          children: [
            Image.network(
              state.cartProducts[index].image,
              width: 100,
              height: 100,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ProductTitle(product: state.cartProducts[index]),
                  SizedBox(height: 5),
                  _ProductDescription(product: state.cartProducts[index]),
                  SizedBox(height: 10),
                  _ProductCategory(product: state.cartProducts[index]),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () =>
                            state.deleteCartProduct(state.cartProducts[index]),
                        icon: Icon(Icons.delete),
                      ),
                      _ProductPrice(product: state.cartProducts[index]),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    // return ListTile(title: Text(cartProducts?[index].description ?? 'null'));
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
