import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/extension/number_ext.dart';
import 'package:boston_flavio_app/features/cart/presentation/notifier/cart_provider.dart';
import 'package:boston_flavio_app/features/cart/presentation/widgets/cart_item.dart';
import 'package:boston_flavio_app/features/order/domain/order_dto.dart';
import 'package:boston_flavio_app/features/order/presentation/screens/order_screen.dart';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final carts = ref.watch(cart);

    return Scaffold(
      backgroundColor: AppColors.backgroundGray,
      appBar: AppBar(),
      bottomNavigationBar: Ink(
        color: Colors.white,
        height: 75,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 5),
                  Text('Subtotal', style: AppTypography.caption1Regular),
                  carts.maybeWhen(
                    data: (data) => Text(
                      data.totalPrice?.inRupiah ?? "",
                      style: AppTypography.body1Semibold,
                    ),
                    orElse: () => Container(),
                  ),
                ],
              ),
              Ink(
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 8.0,
                  ),
                  child: carts.maybeWhen(
                    data: (data) => InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const OrderScreen(),
                            settings: RouteSettings(
                              arguments: OrderDto(
                                amount: data.totalPrice!.toDouble(),
                                paymentStatus: 'pending',
                                paymentMethod: 'transfer_bca_va',
                              ).toJson(),
                            ),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Text(
                        "Checkout",
                        style: AppTypography.caption1Regular.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    orElse: () => InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(20),
                      child: Text(
                        "........",
                        style: AppTypography.caption1Regular.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: carts.when(
            data: (e) => ListView(
              children: [
                ...(e.items ?? []).map(
                  (e) => CartItem(e, onDecrease: () {}, onIncrease: () {}),
                ),
              ],
            ),
            // todo change to grey bits
            loading: () =>
                Text('Loading...', style: AppTypography.caption1Regular),
            error: (e, _) => Text(
              'Something went wrong: $e',
              style: AppTypography.caption1Regular,
            ),
          ),
        ),
      ),
    );
  }
}
