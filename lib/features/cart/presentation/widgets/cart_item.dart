import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/di/app_di.dart';
import 'package:boston_flavio_app/extension/number_ext.dart';
import 'package:boston_flavio_app/features/cart/data/cart.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CartItem extends ConsumerWidget {
  const CartItem(
    this.item, {
    super.key,
    required this.onDecrease,
    required this.onIncrease,
  });

  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  final CartItems item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final baseUrl = ref.watch(dioProvider).options.baseUrl;
    return Ink(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
      ),
      height: 85,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 75,
              child: CachedNetworkImage(
                imageUrl: "$baseUrl/storage/${item.pict}",
                fit: BoxFit.cover,
                memCacheHeight: 300,
                errorWidget: (context, url, error) {
                  return Text(
                    'error $error',
                    style: AppTypography.caption1Regular,
                  );
                },
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 100,
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          item.title ?? "",
                          style: AppTypography.body2Regular,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  item.price?.inRupiah ?? "",
                  style: AppTypography.body1Semibold,
                ),
              ],
            ),
            Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Wool", style: AppTypography.caption1Regular),
                Row(
                  spacing: 10,
                  children: [
                    Ink(
                      decoration: BoxDecoration(
                        color: AppColors.backgroundGray,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: InkWell(
                        onTap: onDecrease,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text('-'),
                        ),
                      ),
                    ),
                    Text(
                      item.productQty ?? "",
                      style: AppTypography.body2Regular,
                    ),
                    Ink(
                      decoration: BoxDecoration(
                        color: AppColors.backgroundGray,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: InkWell(
                        onTap: onIncrease,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text('+'),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
