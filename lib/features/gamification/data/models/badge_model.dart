import '../../domain/entities/badge.dart';

class BadgeModel extends Badge {
  const BadgeModel({
    required super.id,
    required super.name,
    required super.nameEn,
    required super.description,
    required super.descriptionEn,
    required super.icon,
    required super.pointsRequired,
    required super.category,
    required super.rarity,
    required super.image,
  });

  factory BadgeModel.fromJson(Map<String, dynamic> json) {
    return BadgeModel(
      id: json['id'] as String,
      name: json['name'] as String,
      nameEn: json['nameEn'] as String,
      description: json['description'] as String,
      descriptionEn: json['descriptionEn'] as String,
      icon: json['icon'] as String,
      pointsRequired: json['pointsRequired'] as int,
      category: json['category'] as String,
      rarity: json['rarity'] as String,
      image: json['image'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'nameEn': nameEn,
      'description': description,
      'descriptionEn': descriptionEn,
      'icon': icon,
      'pointsRequired': pointsRequired,
      'category': category,
      'rarity': rarity,
      'image': image,
    };
  }
}

class PointsActionModel extends PointsAction {
  const PointsActionModel({
    required super.action,
    required super.points,
    required super.description,
    required super.descriptionEn,
  });

  factory PointsActionModel.fromJson(Map<String, dynamic> json) {
    return PointsActionModel(
      action: json['action'] as String,
      points: json['points'] as int,
      description: json['description'] as String,
      descriptionEn: json['descriptionEn'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'action': action,
      'points': points,
      'description': description,
      'descriptionEn': descriptionEn,
    };
  }
}
