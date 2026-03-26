import 'package:equatable/equatable.dart';

class Badge extends Equatable {
  final String id;
  final String name;
  final String nameEn;
  final String description;
  final String descriptionEn;
  final String icon;
  final int pointsRequired;
  final String category;
  final String rarity; // common, uncommon, rare, epic, legendary
  final String image;

  const Badge({
    required this.id,
    required this.name,
    required this.nameEn,
    required this.description,
    required this.descriptionEn,
    required this.icon,
    required this.pointsRequired,
    required this.category,
    required this.rarity,
    required this.image,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        nameEn,
        description,
        descriptionEn,
        icon,
        pointsRequired,
        category,
        rarity,
        image,
      ];
}

class UserProfile extends Equatable {
  final int totalPoints;
  final List<String> earnedBadges;
  final int visitedPlaces;
  final int completedTrails;
  final int checkIns;
  final int consecutiveDays;

  const UserProfile({
    required this.totalPoints,
    required this.earnedBadges,
    required this.visitedPlaces,
    required this.completedTrails,
    required this.checkIns,
    required this.consecutiveDays,
  });

  @override
  List<Object?> get props => [
        totalPoints,
        earnedBadges,
        visitedPlaces,
        completedTrails,
        checkIns,
        consecutiveDays,
      ];
}

class PointsAction extends Equatable {
  final String action;
  final int points;
  final String description;
  final String descriptionEn;

  const PointsAction({
    required this.action,
    required this.points,
    required this.description,
    required this.descriptionEn,
  });

  @override
  List<Object?> get props => [action, points, description, descriptionEn];
}
