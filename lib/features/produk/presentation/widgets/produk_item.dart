import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/extension/number_ext.dart';
import 'package:boston_flavio_app/features/produk/data/produk.dart';
import 'package:boston_flavio_app/widgets/bearer_image.dart';
import 'package:boston_flavio_app/widgets/stars.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProdukItem extends ConsumerWidget {
  const ProdukItem(this._produk, {super.key});

  final Produk _produk;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      spacing: 5,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(20),
          child: BearerImage(
            path: _produk.productPicts?.first ?? "",
            fit: BoxFit.cover,
            memCacheHeight: 300,
          ),
        ),
        Text(_produk.productCategory, style: AppTypography.caption2Regular),
        Text(_produk.productTitle ?? "", style: AppTypography.body2Semibold),
        Row(
          spacing: 5,
          children: [
            Stars(rating: 0, maxStars: 5, size: 10),
            Text(
              _produk.reviewAvg.toString(),
              style: AppTypography.caption2Regular,
            ),
          ],
        ),
        Text(
          _produk.productPrice?.inRupiah ?? "",
          style: AppTypography.body1Semibold.copyWith(color: AppColors.primary),
        ),
      ],
    );
  }
}
