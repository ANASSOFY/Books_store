import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/home_cubit.dart';
import 'book_details_screen.dart';
import 'cart_screen.dart';
import 'checkout_card_screen.dart';
import 'edit_profile_screen.dart';
import 'home_screen.dart';
import 'my_orders_screen.dart';
import 'order_success_screen.dart';
import 'place_order_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';
import 'update_password_screen.dart';
import 'wishlist_screen.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.page != HomePage.tabs) {
          return switch (state.page) {
            HomePage.search => const SearchScreen(),
            HomePage.bookDetails => const BookDetailsScreen(),
            HomePage.placeOrder => const PlaceOrderScreen(),
            HomePage.checkoutCard => const CheckoutCardScreen(),
            HomePage.orderSuccess => const OrderSuccessScreen(),
            HomePage.editProfile => const EditProfileScreen(),
            HomePage.updatePassword => const UpdatePasswordScreen(),
            HomePage.myOrders => const MyOrdersScreen(),
            HomePage.tabs => const SizedBox.shrink(),
          };
        }
        return Scaffold(
          body: IndexedStack(
            index: state.bottomNavIndex,
            children: const [
              HomeScreen(),
              WishlistScreen(),
              CartScreen(),
              ProfileScreen(),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: state.bottomNavIndex,
            onTap: (index) => context.read<HomeCubit>().setBottomNavIndex(index),
            selectedItemColor: const Color(0xFFB79546),
            unselectedItemColor: Colors.black45,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
              BottomNavigationBarItem(icon: Icon(Icons.bookmark_border), label: ''),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                label: '',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
            ],
          ),
        );
      },
    );
  }
}
