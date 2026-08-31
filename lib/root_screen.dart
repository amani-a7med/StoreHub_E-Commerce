import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/utils/app_colors.dart';
import 'home/presentation/home_screen.dart';
import 'wishlist/presentation/wishlist_screen.dart';
import 'cart/presentation/cart_screen.dart';
import 'orders_profile/presentation/profile_screen.dart';
import 'cart/cubit/cart_cubit.dart';

/// Shown after successful login. Hosts the bottom navigation
/// (Home, Wishlist, Cart, Profile).
class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _index = 0;

  final _screens = const [
    HomeScreen(),
    WishlistScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    // Keep the cart badge count accurate even before opening the Cart tab.
    context.read<CartCubit>().loadCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: BlocSelector<CartCubit, CartState, int>(
        selector: (state) => state is CartLoaded ? state.itemCount : 0,
        builder: (context, cartCount) {
          return BottomNavigationBar(
            currentIndex: _index,
            selectedItemColor: AppColors.primary,
            type: BottomNavigationBarType.fixed,
            onTap: (i) => setState(() => _index = i),
            items: [
              const BottomNavigationBarItem(
                  icon: Icon(Icons.home), label: 'Home'),
              const BottomNavigationBarItem(
                  icon: Icon(Icons.favorite), label: 'Wishlist'),
              BottomNavigationBarItem(
                icon: Badge(
                  label: Text('$cartCount'),
                  isLabelVisible: cartCount > 0,
                  child: const Icon(Icons.shopping_cart),
                ),
                label: 'Cart',
              ),
              const BottomNavigationBarItem(
                  icon: Icon(Icons.person), label: 'Profile'),
            ],
          );
        },
      ),
    );
  }
}
