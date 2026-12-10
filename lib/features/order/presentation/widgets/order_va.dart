import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/di/app_di.dart';
import 'package:boston_flavio_app/features/order/data/order.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

// "image/GxLW1qEX78YA7Dlfz9sBwjfoPNB9Uz9hlOpqoz0E.webp",
// "image/2ggmOlOlpmPRKZtp7RFzYYx7B32TBRiuGyWBVl1S.png",
// "image/zr0sEgjhO5HNzXPJ6S61k8rZ3WDQaKH0hoGuRSZB.png"
class OrderVa extends ConsumerWidget {
  const OrderVa({super.key, required this.order, this.showSteps = true});

  final Order order;
  final bool showSteps;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final baseUrl = ref.watch(dioProvider).options.baseUrl;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.backgroundGrayLight,
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 4),
        child: Column(
          spacing: 10,
          children: [
            Column(
              children: [
                Row(
                  spacing: 10,
                  children: [
                    Flexible(
                      child: SizedBox(
                        width: 75,
                        child: CachedNetworkImage(
                          imageUrl:
                              '$baseUrl/storage/image/GxLW1qEX78YA7Dlfz9sBwjfoPNB9Uz9hlOpqoz0E.webp',
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.paymentMethod ?? "",
                            style: AppTypography.body2Semibold,
                          ),
                          Text(
                            "Verifikasi Otomatis lewat VA",
                            style: AppTypography.caption1Regular,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.backgroundGray,
                  ),
                ),
              ],
            ),

            Column(
              spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Nomor Virtual Account",
                  style: AppTypography.body2Regular,
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  padding: EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        order.vaNumber.toString(),
                        style: AppTypography.body1Semibold.copyWith(
                          fontFamily: 'monospace',
                        ),
                      ),
                      InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () {
                          Clipboard.setData(
                            ClipboardData(text: order.vaNumber.toString()),
                          );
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
                            color: AppColors.backgroundBlue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: EdgeInsetsGeometry.all(8),
                            child: Row(
                              spacing: 5,
                              children: [
                                Icon(
                                  Icons.copy,
                                  color: AppColors.primary,
                                  size: 15,
                                ),
                                Text(
                                  "Salin",
                                  style: AppTypography.body2Semibold.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(),
            if (showSteps)
              ...(order.paymentInstructions ?? []).map((e) {
                return ExpansionTile(
                  title: Text(
                    e.title ?? "",
                    style: AppTypography.caption1Regular,
                  ),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  shape: const Border(),
                  collapsedShape: const Border(),
                  children: [
                    ...e.steps!.map(
                      (e) => Text('- $e\n', style: AppTypography.body2Regular),
                    ),
                  ],
                );
              }),
            SizedBox(),
          ],
        ),
      ),
    );
  }
}
