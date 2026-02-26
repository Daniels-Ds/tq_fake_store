import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tq_fake_store/domain/model/product.dart';
import 'package:tq_fake_store/domain/state/home_state.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeState>().getProduct();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<HomeState>();
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    final products = state.products;

    if (products == null) {
      return const Center(child: Text('Продукты не найдены'));
    }
    return SafeArea(
      child: ListView.builder(
        itemCount: state.products!.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Image.network(products[index].image, width: 100, height: 100),
                  Expanded(
                    child: Column(
                      children: [
                        _ProductTitle(product: products[index]),
                        SizedBox(height: 5),
                        _ProductDescription(product: products[index]),
                        SizedBox(height: 10),
                        _ProductCategory(product: products[index]),
                        _ProductPrice(product: products[index]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ProductPrice extends StatelessWidget {
  const _ProductPrice({super.key, required this.product});

  final Product? product;

  @override
  Widget build(BuildContext context) {
    return Text('${product!.price} \$', style: TextStyle(fontSize: 20));
  }
}

class _ProductCategory extends StatelessWidget {
  const _ProductCategory({super.key, required this.product});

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
  const _ProductDescription({super.key, required this.product});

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
  const _ProductTitle({super.key, required this.product});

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
