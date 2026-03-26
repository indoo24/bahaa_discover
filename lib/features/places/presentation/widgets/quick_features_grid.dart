import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../trails/presentation/screens/trails_list_screen.dart';
import '../../../gamification/presentation/screens/badges_screen.dart';
import '../../../premium/presentation/screens/premium_screen.dart';
import '../../../offline/presentation/screens/offline_setup_screen.dart';
import '../../../ar/presentation/screens/ar_placeholder_screen.dart';
import '../../../qr/presentation/screens/qr_scan_screen.dart';

class QuickFeaturesGrid extends StatelessWidget {
  const QuickFeaturesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'المزايا والخدمات',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: [
            _buildFeatureCard(
              context,
              'مسارات المشي',
              Icons.hiking,
              Colors.green,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TrailsListScreen(),
                ),
              ),
            ),
            _buildFeatureCard(
              context,
              'الأوسمة',
              Icons.emoji_events,
              Colors.amber,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BadgesScreen(),
                ),
              ),
            ),
            _buildFeatureCard(
              context,
              'بريميوم',
              Icons.workspace_premium,
              Colors.purple,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PremiumScreen(),
                ),
              ),
              isPremium: true,
            ),
            _buildFeatureCard(
              context,
              'مسح QR',
              Icons.qr_code_scanner,
              AppColors.primary,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const QRScanScreen(),
                ),
              ),
            ),
            _buildFeatureCard(
              context,
              'بدون إنترنت',
              Icons.cloud_off,
              Colors.blue,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const OfflineSetupScreen(),
                ),
              ),
            ),
            _buildFeatureCard(
              context,
              'واقع معزز',
              Icons.view_in_ar,
              Colors.orange,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ARPlaceholderScreen(),
                ),
              ),
              badge: 'قريباً',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFeatureCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap, {
    bool isPremium = false,
    String? badge,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 36,
                    color: color,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            if (isPremium)
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.amber,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.star,
                    size: 12,
                    color: Colors.white,
                  ),
                ),
              ),
            if (badge != null)
              Positioned(
                top: 4,
                left: 4,
                right: 4,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    badge,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
