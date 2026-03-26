import 'package:dartz/dartz.dart';

import '../../domain/entities/place.dart';


/// Data model for Place
/// This extends the domain entity and adds JSON serialization
class PlaceModel extends Place {
  const PlaceModel({
    required super.id,
    required super.name,
    required super.nameEn,
    required super.type,
    required super.category,
    required super.rating,
    required super.reviewsCount,
    required super.description,
    required super.descriptionEn,
    required super.images,
    required super.location,
    required super.distance,
    required super.facilities,
    required super.isOpen,
    required super.openingHours,
    required super.entryFee,
    required super.entryFeeEn,
    required super.bestTimeToVisit,
    required super.tags,
    required super.visitCount,
    required super.crowdLevel,
    required super.isSponsored,
    required super.isOfflineReady,
    required super.hasARGuide,
    required super.bestForPhotos,
  });

  /// Create PlaceModel from JSON
  factory PlaceModel.fromJson(Map<String, dynamic> json) {
    return PlaceModel(
      id: json['id'] as String,
      name: json['name'] as String,
      nameEn: json['nameEn'] as String,
      type: json['type'] as String,
      category: json['category'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewsCount: json['reviewsCount'] as int,
      description: json['description'] as String,
      descriptionEn: json['descriptionEn'] as String,
      images: List<String>.from(json['images'] as List),
      location: PlaceLocationModel.fromJson(json['location'] as Map<String, dynamic>),
      distance: (json['distance'] as num).toDouble(),
      facilities: List<String>.from(json['facilities'] as List),
      isOpen: json['isOpen'] as bool,
      openingHours: json['openingHours'] as String,
      entryFee: json['entryFee'] as String,
      entryFeeEn: json['entryFeeEn'] as String,
      bestTimeToVisit: json['bestTimeToVisit'] as String,
      tags: List<String>.from(json['tags'] as List),
      visitCount: json['visitCount'] as int,
      crowdLevel: json['crowdLevel'] as String,
      isSponsored: json['isSponsored'] as bool,
      isOfflineReady: json['isOfflineReady'] as bool,
      hasARGuide: json['hasARGuide'] as bool,
      bestForPhotos: json['bestForPhotos'] as bool,
    );
  }

  /// Convert PlaceModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'nameEn': nameEn,
      'type': type,
      'category': category,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'description': description,
      'descriptionEn': descriptionEn,
      'images': images,
      'location': (location as PlaceLocationModel).toJson(),
      'distance': distance,
      'facilities': facilities,
      'isOpen': isOpen,
      'openingHours': openingHours,
      'entryFee': entryFee,
      'entryFeeEn': entryFeeEn,
      'bestTimeToVisit': bestTimeToVisit,
      'tags': tags,
      'visitCount': visitCount,
      'crowdLevel': crowdLevel,
      'isSponsored': isSponsored,
      'isOfflineReady': isOfflineReady,
      'hasARGuide': hasARGuide,
      'bestForPhotos': bestForPhotos,
    };
  }
}

class PlaceLocationModel extends PlaceLocation {
  const PlaceLocationModel({
    required super.latitude,
    required super.longitude,
    required super.address,
    required super.addressEn,
  });

  factory PlaceLocationModel.fromJson(Map<String, dynamic> json) {
    return PlaceLocationModel(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      address: json['address'] as String,
      addressEn: json['addressEn'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'addressEn': addressEn,
    };
  }
}
