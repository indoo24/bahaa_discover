import 'package:equatable/equatable.dart';

/// Domain entity for Place
/// This represents the business logic model independent of data source
class Place extends Equatable {
  final String id;
  final String name;
  final String nameEn;
  final String type;
  final String category;
  final double rating;
  final int reviewsCount;
  final String description;
  final String descriptionEn;
  final List<String> images;
  final PlaceLocation location;
  final double distance;
  final List<String> facilities;
  final bool isOpen;
  final String openingHours;
  final String entryFee;
  final String entryFeeEn;
  final String bestTimeToVisit;
  final List<String> tags;
  
  // New fields for upgraded features
  final int visitCount;
  final String crowdLevel; // low, medium, high
  final bool isSponsored;
  final bool isOfflineReady;
  final bool hasARGuide;
  final bool bestForPhotos;

  const Place({
    required this.id,
    required this.name,
    required this.nameEn,
    required this.type,
    required this.category,
    required this.rating,
    required this.reviewsCount,
    required this.description,
    required this.descriptionEn,
    required this.images,
    required this.location,
    required this.distance,
    required this.facilities,
    required this.isOpen,
    required this.openingHours,
    required this.entryFee,
    required this.entryFeeEn,
    required this.bestTimeToVisit,
    required this.tags,
    required this.visitCount,
    required this.crowdLevel,
    required this.isSponsored,
    required this.isOfflineReady,
    required this.hasARGuide,
    required this.bestForPhotos,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        nameEn,
        type,
        category,
        rating,
        reviewsCount,
        description,
        descriptionEn,
        images,
        location,
        distance,
        facilities,
        isOpen,
        openingHours,
        entryFee,
        entryFeeEn,
        bestTimeToVisit,
        tags,
        visitCount,
        crowdLevel,
        isSponsored,
        isOfflineReady,
        hasARGuide,
        bestForPhotos,
      ];
}

class PlaceLocation extends Equatable {
  final double latitude;
  final double longitude;
  final String address;
  final String addressEn;

  const PlaceLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.addressEn,
  });

  @override
  List<Object?> get props => [latitude, longitude, address, addressEn];
}
