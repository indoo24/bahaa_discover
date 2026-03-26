import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const CategoryCard({
    Key? key,
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 32,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// Predefined categories for Al Baha tourism
class TourismCategories {
  static List<Map<String, dynamic>> getCategories() {
    return [
      {
        'title': 'الغابات',
        'icon': Icons.forest,
        'color': AppColors.categoryForest,
        'type': 'forest',
      },
      {
        'title': 'التراث',
        'icon': Icons.account_balance,
        'color': AppColors.categoryHeritage,
        'type': 'heritage',
      },
      {
        'title': 'المنتزهات',
        'icon': Icons.park,
        'color': AppColors.categoryPark,
        'type': 'park',
      },
      {
        'title': 'المطاعم',
        'icon': Icons.restaurant,
        'color': AppColors.categoryRestaurant,
        'type': 'restaurant',
      },
      {
        'title': 'الفنادق',
        'icon': Icons.hotel,
        'color': AppColors.categoryHotel,
        'type': 'hotel',
      },
      {
        'title': 'الأنشطة',
        'icon': Icons.sports_score,
        'color': AppColors.categoryActivity,
        'type': 'activity',
      },
    ];
  }
}
