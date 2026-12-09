import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/features/cart/presentation/screens/cart_screen.dart';
import 'package:boston_flavio_app/features/produk/presentation/screens/produk_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController? controller;
  int currentIndex = 0;

  @override
  void initState() {
    controller = PageController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView(
          controller: controller,
          children: [ProdukScreen(), CartScreen()],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              offset: Offset(0, -1.5),
              blurRadius: 50,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (value) async {
            if (value == 1) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartScreen()),
              );
            } else {
              setState(() {
                currentIndex = value;
              });

              controller?.animateToPage(
                value,
                duration: Durations.medium3,
                curve: Curves.decelerate,
              );
            }
          },
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.primary,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              label: "Cart",
            ),
          ],
        ),
      ),
    );
  }
}
