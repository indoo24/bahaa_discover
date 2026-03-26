import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  final double size;
  final bool showRating;
  
  const RatingStars({
    Key? key,
    required this.rating,
    this.size = 16,
    this.showRating = true,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (index) {
          if (index < rating.floor()) {
            return Icon(
              Icons.star,
              size: size,
              color: AppColors.ratingGold,
            );
          } else if (index < rating) {
            return Icon(
              Icons.star_half,
              size: size,
              color: AppColors.ratingGold,
            );
          } else {
            return Icon(
              Icons.star_border,
              size: size,
              color: AppColors.ratingGold,
            );
          }
        }),
        if (showRating) ...[
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              fontSize: size * 0.875,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ],
    );
  }
}
