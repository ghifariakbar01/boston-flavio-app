import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/features/order/data/order.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class OrderSuccessDetails extends StatelessWidget {
  const OrderSuccessDetails({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final paidAt = DateTime.tryParse(order.updatedAt ?? '')?.toLocal();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.strokePrimary),
        color: AppColors.surfaceGray,
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        spacing: 10,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Rincian Transaksi", style: AppTypography.body2Semibold),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.successBadgeBg,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  spacing: 5,
                  children: [
                    Container(
                      height: 5,
                      width: 5,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.successPrimary,
                      ),
                    ),
                    Text(
                      "Lunas / Berhasil",
                      style: AppTypography.caption1Semibold.copyWith(
                        color: AppColors.successTextDark,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Container(height: 1, color: AppColors.strokePrimary),
          _Row("Metode Pembayaran", order.paymentMethod ?? ''),
          _Row(
            "Nomor Virtual Account",
            order.vaNumber?.toString() ?? '',
            mono: true,
          ),
          _Row(
            "ID Transaksi",
            order.transactionId ?? '',
            mono: true,
            copyable: true,
          ),
          _Row("ID Pesanan", order.orderId ?? '', mono: true, copyable: true),
          _Row(
            "Waktu Pembayaran",
            paidAt == null
                ? '-'
                : DateFormat("EEE, dd MMM yyyy, HH:mm").format(paidAt),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(
    this.label,
    this.value, {
    this.mono = false,
    this.copyable = false,
  });

  final String label;
  final String value;
  final bool mono;
  final bool copyable;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTypography.body2Regular.copyWith(color: AppColors.textGray),
        ),
        Flexible(
          child: Row(
            spacing: 6,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.body2Semibold.copyWith(
                    fontFamily: mono ? 'monospace' : null,
                  ),
                ),
              ),
              if (copyable)
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: value));
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text("Tersalin!"),
                          duration: Duration(seconds: 2),
                        ),
                      );
                  },
                  child: Ink(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.strokePrimary),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    child: Row(
                      spacing: 4,
                      children: [
                        Icon(Icons.copy, color: AppColors.primary, size: 12),
                        Text(
                          "Salin",
                          style: AppTypography.caption1Semibold.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
