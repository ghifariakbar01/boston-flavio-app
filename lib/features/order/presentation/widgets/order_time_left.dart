import 'dart:async';

import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:flutter/material.dart';

class OrderTimeLeft extends StatefulWidget {
  const OrderTimeLeft({super.key, required this.expiredDate});

  final DateTime expiredDate;

  @override
  State<OrderTimeLeft> createState() => _OrderTimeLeftState();
}

class _OrderTimeLeftState extends State<OrderTimeLeft> {
  Timer? _timer;
  late Duration _remaining;

  @override
  void initState() {
    super.initState();
    _remaining = _calcRemaining();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final remaining = _calcRemaining();
      setState(() => _remaining = remaining);
      if (remaining == Duration.zero) _timer?.cancel();
    });
  }

  @override
  void didUpdateWidget(covariant OrderTimeLeft oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.expiredDate != widget.expiredDate) {
      _remaining = _calcRemaining();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Duration _calcRemaining() {
    final diff = widget.expiredDate.difference(DateTime.now());
    return diff.isNegative ? Duration.zero : diff;
  }

  String _format(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inHours)}:${two(d.inMinutes.remainder(60))}:${two(d.inSeconds.remainder(60))}';
  }

  @override
  Widget build(BuildContext context) {
    final isValid = _remaining > Duration.zero;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Text(
              "SISA WAKTU: ",
              style: AppTypography.body2Regular.copyWith(color: Colors.white),
            ),
            Text(
              _format(_remaining),
              style: AppTypography.body2Semibold.copyWith(
                color: isValid ? Colors.white : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
