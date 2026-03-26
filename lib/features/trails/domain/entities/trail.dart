import 'package:equatable/equatable.dart';

class Trail extends Equatable {
  final String id;
  final String name;
  final String nameEn;
  final String difficulty; // easy, medium, hard
  final double distanceKm;
  final int durationMinutes;
  final int elevationGain;
  final double rating;
  final int reviewsCount;
  final String description;
  final String descriptionEn;
  final List<String> images;
  final TrailLocation startLocation;
  final List<String> safetyNotes;
  final List<String> safetyNotesEn;
  final List<Waypoint> waypoints;
  final List<String> facilities;
  final String bestSeason;
  final String crowdLevel;
  final bool isPremium;
  final List<String> tags;

  const Trail({
    required this.id,
    required this.name,
    required this.nameEn,
    required this.difficulty,
    required this.distanceKm,
    required this.durationMinutes,
    required this.elevationGain,
    required this.rating,
    required this.reviewsCount,
    required this.description,
    required this.descriptionEn,
    required this.images,
    required this.startLocation,
    required this.safetyNotes,
    required this.safetyNotesEn,
    required this.waypoints,
    required this.facilities,
    required this.bestSeason,
    required this.crowdLevel,
    required this.isPremium,
    required this.tags,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        nameEn,
        difficulty,
        distanceKm,
        durationMinutes,
        elevationGain,
        rating,
        reviewsCount,
        description,
        descriptionEn,
        images,
        startLocation,
        safetyNotes,
        safetyNotesEn,
        waypoints,
        facilities,
        bestSeason,
        crowdLevel,
        isPremium,
        tags,
      ];
}

class TrailLocation extends Equatable {
  final double latitude;
  final double longitude;
  final String name;
  final String nameEn;

  const TrailLocation({
    required this.latitude,
    required this.longitude,
    required this.name,
    required this.nameEn,
  });

  @override
  List<Object?> get props => [latitude, longitude, name, nameEn];
}

class Waypoint extends Equatable {
  final String name;
  final double latitude;
  final double longitude;

  const Waypoint({
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  @override
  List<Object?> get props => [name, latitude, longitude];
}
