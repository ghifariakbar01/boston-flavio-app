import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:flutter/material.dart';

class ButtonPrimary extends StatelessWidget {
  final String label;
  final bool? isLoading;
  final VoidCallback? onTap;

  const ButtonPrimary({
    super.key,
    this.isLoading = false,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Ink(
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
          child: Center(
            child: isLoading ?? false
                ? SizedBox.square(
                    dimension: 10,
                    child: CircularProgressIndicator(),
                  )
                : Text(
                    label,
                    style: AppTypography.body1Semibold.copyWith(
                      color: Colors.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
