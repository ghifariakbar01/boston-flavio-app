import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/features/produk/presentation/notifier/produk_provider.dart';
import 'package:boston_flavio_app/features/produk/presentation/widgets/produk_item.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProdukScreen extends ConsumerStatefulWidget {
  const ProdukScreen({super.key});

  @override
  ConsumerState<ProdukScreen> createState() => _ProdukScreenState();
}

class _ProdukScreenState extends ConsumerState<ProdukScreen> {
  @override
  Widget build(BuildContext context) {
    final products = ref.watch(produk);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              leading: Text("For you", style: AppTypography.body1Semibold),
            ),
            products.when(
              data: (e) => SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 1 / 2,
                ),
                delegate: SliverChildBuilderDelegate((context, index) {
                  final product = e[index];
                  return ProdukItem(product); // Widget kartu produkmu
                }, childCount: e.length),
              ),
              // todo change to grey bits
              loading: () => SliverToBoxAdapter(
                child: Text('Loading...', style: AppTypography.caption1Regular),
              ),
              error: (e, _) => SliverToBoxAdapter(
                child: Text(
                  'Something went wrong: $e',
                  style: AppTypography.caption1Regular,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
