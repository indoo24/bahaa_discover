import 'package:flutter/material.dart';
import '../../domain/entities/badge.dart' as gamification;

class BadgeCard extends StatelessWidget {
  final gamification.Badge badge;
  final bool isEarned;
  final VoidCallback? onTap;

  const BadgeCard({
    super.key,
    required this.badge,
    required this.isEarned,
    this.onTap,
  });

  Color _getRarityColor() {
    switch (badge.rarity) {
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

  IconData _getBadgeIcon() {
    switch (badge.icon) {
      case 'star':
        return Icons.star;
      case 'forest':
        return Icons.forest;
      case 'castle':
        return Icons.castle;
      case 'mountain':
        return Icons.terrain;
      case 'camera':
        return Icons.camera_alt;
      case 'calendar':
        return Icons.calendar_today;
      case 'trophy':
        return Icons.emoji_events;
      case 'map':
        return Icons.map;
      case 'crown':
        return Icons.workspace_premium;
      case 'shopping':
        return Icons.shopping_bag;
      default:
        return Icons.emoji_events;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: isEarned ? 4 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isEarned ? _getRarityColor() : Colors.grey.shade300,
          width: 2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Badge Icon
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isEarned
                          ? _getRarityColor().withOpacity(0.2)
                          : Colors.grey.shade200,
                      border: Border.all(
                        color: isEarned ? _getRarityColor() : Colors.grey,
                        width: 3,
                      ),
                    ),
                    child: Icon(
                      _getBadgeIcon(),
                      size: 40,
                      color: isEarned ? _getRarityColor() : Colors.grey,
                    ),
                  ),
                  if (!isEarned)
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withOpacity(0.5),
                      ),
                      child: const Icon(
                        Icons.lock,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // Badge Name
              Text(
                badge.name,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isEarned ? Colors.black : Colors.grey,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),

              // Points Required
              if (!isEarned)
                Text(
                  '${badge.pointsRequired} نقطة',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
