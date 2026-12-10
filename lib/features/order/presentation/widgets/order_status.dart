import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:flutter/material.dart';

sealed class Status {}

class Success extends Status {}

class Pending extends Status {}

class OrderStatus extends StatelessWidget {
  const OrderStatus(this.status, {super.key});

  final Status status;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Builder(
          builder: (_) {
            switch (status) {
              case Success():
                return Row(
                  spacing: 10,
                  children: [
                    Container(
                      height: 5,
                      width: 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.green,
                      ),
                    ),
                    Text(
                      "Pembayaran Berhasil",
                      style: AppTypography.body2Semibold.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                );
              case Pending():
                return Row(
                  spacing: 10,
                  children: [
                    Container(
                      height: 5,
                      width: 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.orange,
                      ),
                    ),
                    Text(
                      "Menunggu Pembayaran",
                      style: AppTypography.body2Semibold.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                );
            }
          },
        ),
      ),
    );
  }
}
