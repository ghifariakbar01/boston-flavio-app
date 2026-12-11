import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:flutter/material.dart';

class ButtonSecondary extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const ButtonSecondary({super.key, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Ink(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.backgroundGray),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
          child: Center(
            child: Text(
              label,
              style: AppTypography.body1Semibold.copyWith(),
            ),
          ),
        ),
      ),
    );
  }
}
