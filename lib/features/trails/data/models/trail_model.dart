import '../../domain/entities/trail.dart';

class TrailModel extends Trail {
  const TrailModel({
    required super.id,
    required super.name,
    required super.nameEn,
    required super.difficulty,
    required super.distanceKm,
    required super.durationMinutes,
    required super.elevationGain,
    required super.rating,
    required super.reviewsCount,
    required super.description,
    required super.descriptionEn,
    required super.images,
    required super.startLocation,
    required super.safetyNotes,
    required super.safetyNotesEn,
    required super.waypoints,
    required super.facilities,
    required super.bestSeason,
    required super.crowdLevel,
    required super.isPremium,
    required super.tags,
  });

  factory TrailModel.fromJson(Map<String, dynamic> json) {
    return TrailModel(
      id: json['id'] as String,
      name: json['name'] as String,
      nameEn: json['nameEn'] as String,
      difficulty: json['difficulty'] as String,
      distanceKm: (json['distanceKm'] as num).toDouble(),
      durationMinutes: json['durationMinutes'] as int,
      elevationGain: json['elevationGain'] as int,
      rating: (json['rating'] as num).toDouble(),
      reviewsCount: json['reviewsCount'] as int,
      description: json['description'] as String,
      descriptionEn: json['descriptionEn'] as String,
      images: (json['images'] as List).map((e) => e as String).toList(),
      startLocation: TrailLocationModel.fromJson(
          json['startLocation'] as Map<String, dynamic>),
      safetyNotes:
          (json['safetyNotes'] as List).map((e) => e as String).toList(),
      safetyNotesEn:
          (json['safetyNotesEn'] as List).map((e) => e as String).toList(),
      waypoints: (json['waypoints'] as List)
          .map((e) => WaypointModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      facilities:
          (json['facilities'] as List).map((e) => e as String).toList(),
      bestSeason: json['bestSeason'] as String,
      crowdLevel: json['crowdLevel'] as String,
      isPremium: json['isPremium'] as bool,
      tags: (json['tags'] as List).map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'nameEn': nameEn,
      'difficulty': difficulty,
      'distanceKm': distanceKm,
      'durationMinutes': durationMinutes,
      'elevationGain': elevationGain,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'description': description,
      'descriptionEn': descriptionEn,
      'images': images,
      'startLocation': (startLocation as TrailLocationModel).toJson(),
      'safetyNotes': safetyNotes,
      'safetyNotesEn': safetyNotesEn,
      'waypoints':
          waypoints.map((w) => (w as WaypointModel).toJson()).toList(),
      'facilities': facilities,
      'bestSeason': bestSeason,
      'crowdLevel': crowdLevel,
      'isPremium': isPremium,
      'tags': tags,
    };
  }
}

class TrailLocationModel extends TrailLocation {
  const TrailLocationModel({
    required super.latitude,
    required super.longitude,
    required super.name,
    required super.nameEn,
  });

  factory TrailLocationModel.fromJson(Map<String, dynamic> json) {
    return TrailLocationModel(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      name: json['name'] as String,
      nameEn: json['nameEn'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'name': name,
      'nameEn': nameEn,
    };
  }
}

class WaypointModel extends Waypoint {
  const WaypointModel({
    required super.name,
    required super.latitude,
    required super.longitude,
  });

  factory WaypointModel.fromJson(Map<String, dynamic> json) {
    return WaypointModel(
      name: json['name'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
