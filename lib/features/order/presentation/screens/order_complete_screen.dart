import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/extension/number_ext.dart';
import 'package:boston_flavio_app/features/order/presentation/notifier/order_provider.dart';
import 'package:boston_flavio_app/features/order/presentation/widgets/order_success_details.dart';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:lottie/lottie.dart';

class OrderCompleteScreen extends ConsumerStatefulWidget {
  const OrderCompleteScreen({super.key});

  @override
  ConsumerState<OrderCompleteScreen> createState() =>
      _OrderCompleteScreenState();
}

class _OrderCompleteScreenState extends ConsumerState<OrderCompleteScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final orders = ref.watch(order);

    return Scaffold(
      backgroundColor: AppColors.backgroundGray,
      appBar: AppBar(
        title: Text("Detail Pembayaran", style: AppTypography.body1Semibold),
      ),
      bottomNavigationBar: Ink(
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
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Ink(
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: InkWell(
                onTap: () =>
                    Navigator.of(context).popUntil((route) => route.isFirst),
                child: Center(
                  child: Text(
                    "Belanja Lagi",
                    style: AppTypography.body1Semibold.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: orders.when(
            data: (data) {
              if (data == null) {
                return Text("No data", style: AppTypography.caption1Regular);
              }
              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 4.0,
                  horizontal: 12.0,
                ),
                child: ListView(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 16,
                      children: [
                        Ink(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: AppColors.successSoftBorder,
                            ),
                            color: AppColors.successSoftBg,
                          ),
                          padding: EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 5,
                            children: [
                              SizedBox(
                                width: 100,
                                child: Lottie.asset(
                                  'assets/success_tick.json',
                                  controller: _controller,
                                  repeat: true,
                                  onLoaded: (composition) {
                                    _controller
                                      ..duration = composition.duration
                                      ..forward();
                                  },
                                ),
                              ),
                              Text(
                                "Pembayaran Berhasil!",
                                style: AppTypography.body2Semibold,
                              ),
                              Text(
                                "Terima kasih, pembayaranmu telah kami terima dan pesanan sedang diproses.",
                                style: AppTypography.body2Regular,
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(),
                              Container(
                                height: 1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: AppColors.successSoftBorder,
                                ),
                              ),
                              SizedBox(),
                              Text(
                                "TOTAL DIBAYAR",
                                style: AppTypography.body1Semibold.copyWith(
                                  color: AppColors.successDark,
                                ),
                              ),
                              Text(
                                data.amount?.inRupiah ?? '',
                                style: AppTypography.body1Semibold.copyWith(),
                              ),
                            ],
                          ),
                        ),

                        OrderSuccessDetails(order: data),
                      ],
                    ),
                  ],
                ),
              );
            },
            error: (error, st) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Something went wrong. $error",
                  style: AppTypography.caption1Regular,
                ),
              );
            },
            loading: () {
              return Center(
                child: SizedBox.square(
                  dimension: 5,
                  child: CircularProgressIndicator(),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
