import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tq_fake_store/core/theme/app_color.dart';
import 'package:tq_fake_store/domain/state/home_state.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:tq_fake_store/presentation/cart_screen.dart';
import 'package:tq_fake_store/presentation/shop_screens.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  HomeState? _homeState;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _homeState = context.read<HomeState>();
  }

  @override
  void dispose() {
    final state = _homeState;
    if (state != null) {
      state.removeListener(state.onScroll);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<HomeState>();
    final products = state.products;
    final controller = PageController();
    List<Widget> screens = [
      CartScreen(state: state),
      ShopScreen(state: state, products: products, controller: controller),
    ];
    if (state.isLoading && (products.isEmpty)) {
      return const Center(child: CircularProgressIndicator());
    }
    if (products.isEmpty) {
      return const Center(child: Text('Продукты не найдены'));
    }
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Stack(
          alignment: AlignmentDirectional.bottomCenter,
          children: [
            PageView(
              controller: controller,
              children: screens,
              onPageChanged: (index) => state.tabNavBar(index),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 40, right: 40, bottom: 20),
              child: Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ?state.cartProducts.isNotEmpty ? _ToPayButton() : null,
                  _NavBar(controller: controller),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToPayButton extends StatelessWidget {
  const _ToPayButton();

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(onPressed: () {}, child: Text('To Pay'));
  }
}

class _NavBar extends StatefulWidget {
  final PageController controller;
  const _NavBar({required this.controller});
  @override
  State<_NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<_NavBar> {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<HomeState>();
    return Container(
      decoration: BoxDecoration(
        color: AppColor.foregroundColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: GNav(
          padding: EdgeInsetsGeometry.symmetric(vertical: 10, horizontal: 10),
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          color: AppColor.backgroundColor,
          activeColor: AppColor.foregroundColor,
          tabBackgroundColor: AppColor.buttonBackgroundColor,
          gap: 10,
          tabs: [
            GButton(icon: Icons.shopping_basket, text: 'Cart'),
            GButton(icon: Icons.shopify_outlined, text: 'Shop'),
          ],
          selectedIndex: state.selectedIndex,
          onTabChange: (index) {
            state.tabNavBar(index);
            widget.controller.animateToPage(
              index,
              duration: const Duration(microseconds: 300),
              curve: Curves.easeInOutBack,
            );
          },
        ),
      ),
    );
  }
}
