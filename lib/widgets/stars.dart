import 'package:flutter/material.dart';

class Stars extends StatelessWidget {
  final int maxStars;
  final int rating;
  final ValueChanged<int>? onRatingChanged;
  final double size;
  final Color color;

  const Stars({
    super.key,
    this.maxStars = 5,
    required this.rating,
    this.onRatingChanged,
    this.size = 32.0,
    this.color = Colors.amber,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(maxStars, (index) {
        final starNumber = index + 1;
        return GestureDetector(
          onTap: onRatingChanged != null
              ? () => onRatingChanged!(starNumber)
              : null,
          child: Icon(
            starNumber <= rating ? Icons.star : Icons.star_border,
            color: color,
            size: size,
          ),
        );
      }),
    );
  }
}
