import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/di/app_di.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BearerImage extends ConsumerWidget {
  const BearerImage({
    super.key,
    required this.path,
    this.memCacheHeight,
    this.fit = BoxFit.cover,
  });

  final String path;

  final BoxFit? fit;
  final int? memCacheHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dio = ref.watch(dioProvider);
    final token = ref.watch(sharedPrefsProvider).getString('token');
    return CachedNetworkImage(
      imageUrl: "${dio.options.baseUrl}/storage/$path".replaceAll('/api/', '/'),
      httpHeaders: {'Authorization': 'Bearer $token'},
      fit: fit,
      memCacheHeight: memCacheHeight,
      errorWidget: (context, url, error) {
        return Text('error $error', style: AppTypography.caption1Regular);
      },
    );
  }
}
