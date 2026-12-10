import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/features/order/domain/order_dto.dart';
import 'package:boston_flavio_app/features/order/presentation/notifier/order_provider.dart';
import 'package:boston_flavio_app/features/order/presentation/screens/order_complete_screen.dart';
import 'package:boston_flavio_app/features/order/presentation/widgets/order_bottom_buttons.dart';
import 'package:boston_flavio_app/features/order/presentation/widgets/order_status.dart';
import 'package:boston_flavio_app/features/order/presentation/widgets/order_time_left.dart';
import 'package:boston_flavio_app/features/order/presentation/widgets/order_va.dart';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

class OrderScreen extends ConsumerStatefulWidget {
  const OrderScreen({super.key});

  @override
  ConsumerState<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends ConsumerState<OrderScreen> {
  OrderDto? dto;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      if (args == null || !mounted) return;

      final dtoArgs = OrderDto.fromJson(args);
      setState(() {
        dto = dtoArgs;
      });
      ref.read(order.notifier).startOrder(dtoArgs);

      ref.listenManual(order, (prev, next) {
        if (prev != next &&
            next.hasValue &&
            next.requireValue?.paymentStatus == 'success') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const OrderCompleteScreen(),
            ),
          );
        }

        if (next.hasError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('-${next.error}')));
        }
      });
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final orders = ref.watch(order);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Menunggu Pembayaran", style: AppTypography.body2Semibold),
      ),
      bottomNavigationBar: OrderBottomButtons(),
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
                    Container(
                      height: 85,
                      decoration: BoxDecoration(
                        color: AppColors.backgroundBlue,
                        border: Border.all(color: AppColors.gradientEnd),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: EdgeInsetsGeometry.all(4),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 5,
                              left: 5,
                              child: OrderStatus(
                                data.paymentStatus!.contains("pending")
                                    ? Pending()
                                    : Success(),
                              ),
                            ),
                            Positioned(
                              top: 5,
                              right: 5,
                              child: OrderTimeLeft(
                                expiredDate: DateTime.parse(data.expiredAt!),
                              ),
                            ),
                            Positioned(
                              bottom: 5,
                              left: 5,
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width,
                                child: Row(
                                  children: [
                                    Flexible(
                                      flex: 2,
                                      child: Wrap(
                                        children: [
                                          Text(
                                            'Selesaikan pembayaran sebelum: ',
                                            maxLines: 2,
                                            style: AppTypography.body2Regular,
                                          ),
                                          Text(
                                            DateFormat(
                                              "EEEE, dd MMM yyyy",
                                            ).format(
                                              DateTime.parse(data.expiredAt!),
                                            ),
                                            style: AppTypography.body2Semibold,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    // ATM Widget
                    OrderVa(order: data),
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
