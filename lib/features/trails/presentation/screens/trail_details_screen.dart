import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/trail.dart';

class TrailDetailsScreen extends StatelessWidget {
  final Trail trail;

  const TrailDetailsScreen({super.key, required this.trail});

  Color _getDifficultyColor() {
    switch (trail.difficulty) {
      case 'easy':
        return Colors.green;
      case 'medium':
        return Colors.orange;
      case 'hard':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getDifficultyLabel() {
    switch (trail.difficulty) {
      case 'easy':
        return 'سهل';
      case 'medium':
        return 'متوسط';
      case 'hard':
        return 'صعب';
      default:
        return trail.difficulty;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                trail.name,
                style: const TextStyle(
                  shadows: [
                    Shadow(color: Colors.black, blurRadius: 10),
                  ],
                ),
              ),
              background: Image.network(
                trail.images.first,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.landscape, size: 64),
                  );
                },
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Difficulty & Premium Badges
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: _getDifficultyColor(),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _getDifficultyLabel(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (trail.isPremium) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.star, color: Colors.white, size: 16),
                              SizedBox(width: 4),
                              Text(
                                'مميز',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Rating
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 24),
                      const SizedBox(width: 4),
                      Text(
                        trail.rating.toString(),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        ' (${trail.reviewsCount} تقييم)',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Stats Cards
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          Icons.straighten,
                          '${trail.distanceKm} كم',
                          'المسافة',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          Icons.access_time,
                          '${trail.durationMinutes} د',
                          'المدة',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          Icons.terrain,
                          '${trail.elevationGain} م',
                          'الارتفاع',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Description
                  Text(
                    'الوصف',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    trail.description,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: Colors.grey[700],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Safety Notes
                  Text(
                    'ملاحظات السلامة',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  ...trail.safetyNotes.map((note) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.warning_amber_rounded,
                                color: Colors.orange, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                note,
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      )),

                  const SizedBox(height: 24),

                  // Facilities
                  if (trail.facilities.isNotEmpty) ...[
                    Text(
                      'المرافق المتاحة',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: trail.facilities.map((facility) {
                        return Chip(
                          label: Text(_getFacilityLabel(facility)),
                          avatar: Icon(
                            _getFacilityIcon(facility),
                            size: 18,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Waypoints
                  Text(
                    'نقاط المسار',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  ...trail.waypoints.asMap().entries.map((entry) {
                    final index = entry.key;
                    final waypoint = entry.value;
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.primary,
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(waypoint.name),
                      subtitle: Text(
                        'إحداثيات: ${waypoint.latitude.toStringAsFixed(4)}, ${waypoint.longitude.toStringAsFixed(4)}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    );
                  }),

                  const SizedBox(height: 24),

                  // Start Location
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.location_on,
                          color: AppColors.primary),
                      title: const Text('نقطة البداية'),
                      subtitle: Text(trail.startLocation.name),
                      trailing: const Icon(Icons.navigation),
                      onTap: () {
                        // TODO: Open in maps app
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('فتح الموقع في خرائط جوجل...'),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Start Trail Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (trail.isPremium) {
                          _showPremiumDialog(context);
                        } else {
                          // TODO: Start trail navigation
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('بدء المسار...'),
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.hiking),
                      label: Text(
                        trail.isPremium ? 'ترقية للوصول' : 'ابدأ المسار',
                        style: const TextStyle(fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            trail.isPremium ? Colors.amber : AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(IconData icon, String value, String label) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getFacilityIcon(String facility) {
    switch (facility) {
      case 'parking':
        return Icons.local_parking;
      case 'restrooms':
        return Icons.wc;
      case 'picnic_areas':
        return Icons.deck;
      case 'trail_markers':
        return Icons.signpost;
      case 'benches':
        return Icons.chair;
      case 'rest_areas':
        return Icons.hotel;
      case 'guide_services':
        return Icons.person;
      case 'cafe':
        return Icons.local_cafe;
      default:
        return Icons.check_circle;
    }
  }

  String _getFacilityLabel(String facility) {
    switch (facility) {
      case 'parking':
        return 'موقف سيارات';
      case 'restrooms':
        return 'دورات مياه';
      case 'picnic_areas':
        return 'مناطق تنزه';
      case 'trail_markers':
        return 'علامات المسار';
      case 'benches':
        return 'مقاعد';
      case 'rest_areas':
        return 'مناطق استراحة';
      case 'guide_services':
        return 'مرشدين';
      case 'cafe':
        return 'كافيه';
      default:
        return facility;
    }
  }

  void _showPremiumDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.star, color: Colors.amber),
            SizedBox(width: 8),
            Text('محتوى مميز'),
          ],
        ),
        content: const Text(
          'هذا المسار متاح فقط لأعضاء البريميوم. قم بالترقية للوصول إلى جميع المسارات المميزة والمزايا الحصرية.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('لاحقاً'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Navigate to premium screen
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
            ),
            child: const Text('ترقية الآن'),
          ),
        ],
      ),
    );
  }
}
