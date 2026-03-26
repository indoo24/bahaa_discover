import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading_widget.dart';
import '../bloc/badges_bloc.dart';
import '../widgets/badge_card.dart';
import '../widgets/points_widget.dart';

class BadgesScreen extends StatefulWidget {
  const BadgesScreen({super.key});

  @override
  State<BadgesScreen> createState() => _BadgesScreenState();
}

class _BadgesScreenState extends State<BadgesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    context.read<BadgesBloc>().add(LoadBadges());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الأوسمة والإنجازات'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'محققة'),
            Tab(text: 'مقفلة'),
          ],
        ),
      ),
      body: BlocBuilder<BadgesBloc, BadgesState>(
        builder: (context, state) {
          if (state is BadgesLoading) {
            return const AppLoadingWidget();
          }

          if (state is BadgesError) {
            return AppErrorWidget(
              message: state.message,
              onRetry: () => context.read<BadgesBloc>().add(LoadBadges()),
            );
          }

          if (state is BadgesLoaded) {
            return Column(
              children: [
                // Profile Header
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withOpacity(0.7)
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    children: [
                      // Points Display
                      PointsWidget(
                        points: state.userProfile.totalPoints,
                        onTap: () => _showPointsDialog(context, state),
                      ),
                      const SizedBox(height: 16),

                      // Stats Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem(
                            Icons.place,
                            state.userProfile.visitedPlaces.toString(),
                            'زيارة',
                          ),
                          _buildStatItem(
                            Icons.hiking,
                            state.userProfile.completedTrails.toString(),
                            'مسار',
                          ),
                          _buildStatItem(
                            Icons.emoji_events,
                            state.earnedBadges.length.toString(),
                            'وسام',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Badges Grid
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      // Earned Badges
                      _buildBadgesGrid(
                        state.earnedBadges,
                        isEarned: true,
                        emptyMessage: 'لم تحصل على أي أوسمة بعد',
                      ),
                      // Locked Badges
                      _buildBadgesGrid(
                        state.lockedBadges,
                        isEarned: false,
                        emptyMessage: 'رائع! حصلت على جميع الأوسمة',
                      ),
                    ],
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildBadgesGrid(List badges,
      {required bool isEarned, required String emptyMessage}) {
    if (badges.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isEarned ? Icons.emoji_events_outlined : Icons.lock_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              emptyMessage,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.85,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: badges.length,
      itemBuilder: (context, index) {
        final badge = badges[index];
        return BadgeCard(
          badge: badge,
          isEarned: isEarned,
          onTap: () => _showBadgeDetails(context, badge, isEarned),
        );
      },
    );
  }

  void _showBadgeDetails(BuildContext context, badge, bool isEarned) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(badge.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(badge.description),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.stars, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                Text(
                  '${badge.pointsRequired} نقطة',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getRarityColor(badge.rarity).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _getRarityLabel(badge.rarity),
                style: TextStyle(
                  color: _getRarityColor(badge.rarity),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
  }

  void _showPointsDialog(BuildContext context, BadgesLoaded state) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.info_outline, color: AppColors.primary),
            SizedBox(width: 8),
            Text('كيف تكسب النقاط؟'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPointAction('زيارة مكان سياحي', 10),
              _buildPointAction('تسجيل وصول', 5),
              _buildPointAction('إكمال مسار مشي', 20),
              _buildPointAction('مشاركة مكان', 3),
              _buildPointAction('كتابة تقييم', 8),
              _buildPointAction('مسح رمز QR', 5),
              _buildPointAction('شراء منتج محلي', 15),
              _buildPointAction('فتح التطبيق يومياً', 2),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
  }

  Widget _buildPointAction(String action, int points) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(action),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.amber.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '+$points',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getRarityColor(String rarity) {
    switch (rarity) {
      case 'common':
        return Colors.grey;
      case 'uncommon':
        return Colors.green;
      case 'rare':
        return Colors.blue;
      case 'epic':
        return Colors.purple;
      case 'legendary':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String _getRarityLabel(String rarity) {
    switch (rarity) {
      case 'common':
        return 'عادي';
      case 'uncommon':
        return 'غير عادي';
      case 'rare':
        return 'نادر';
      case 'epic':
        return 'ملحمي';
      case 'legendary':
        return 'أسطوري';
      default:
        return rarity;
    }
  }
}
