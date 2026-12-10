import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/features/order/presentation/notifier/order_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class OrderBottomButtons extends ConsumerWidget {
  const OrderBottomButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(order);

    return Ink(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, -1),
            color: Colors.black.withAlpha(25),
            blurRadius: 10,
          ),
        ],
      ),
      height: 150,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 10,
          children: [
            orders.when(
              data: (data) => Ink(
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: InkWell(
                  onTap: () {
                    print('data?.transactionId ${data?.transactionId}');
                    if (data?.transactionId != null) {
                      ref
                          .read(order.notifier)
                          .completeOrder(data?.transactionId ?? "");
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 4.0,
                    ),
                    child: Center(
                      child: Text(
                        "Cek Status Pembayaran",
                        style: AppTypography.body1Semibold.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              loading: () => Ink(
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Center(
                    child: SizedBox(
                      width: 15,
                      height: 15,
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  ),
                ),
              ),
              error: (error, stackTrace) => Text(""),
            ),
            // Belanja Lagi
            Ink(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.backgroundGray),
              ),
              child: InkWell(
                onTap: () {
                  //
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 4.0,
                  ),
                  child: Center(
                    child: Text(
                      "Belanja Lagi",
                      style: AppTypography.body1Semibold.copyWith(),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
