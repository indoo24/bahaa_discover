import 'package:dartz/dartz.dart';
import 'dart:math' as math;
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/place.dart';
import '../../domain/repositories/places_repository.dart';
import '../datasources/places_local_data_source.dart';

/// Implementation of PlacesRepository
/// This handles data fetching and error handling
/// TODO: Add caching mechanism when needed
class PlacesRepositoryImpl implements PlacesRepository {
  final PlacesLocalDataSource localDataSource;

  PlacesRepositoryImpl({
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Place>>> getAllPlaces() async {
    try {
      final places = await localDataSource.getAllPlaces();
      return Right(places);
    } on AssetLoadException catch (e) {
      return Left(AssetLoadFailure(e.message));
    } catch (e) {
      return Left(AssetLoadFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Place>> getPlaceById(String id) async {
    try {
      final place = await localDataSource.getPlaceById(id);
      return Right(place);
    } on AssetLoadException catch (e) {
      return Left(AssetLoadFailure(e.message));
    } catch (e) {
      return Left(AssetLoadFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Place>>> getPlacesByCategory(String category) async {
    try {
      final places = await localDataSource.getAllPlaces();
      final filteredPlaces = places
          .where((place) => place.category.toLowerCase() == category.toLowerCase())
          .toList();
      return Right(filteredPlaces);
    } on AssetLoadException catch (e) {
      return Left(AssetLoadFailure(e.message));
    } catch (e) {
      return Left(AssetLoadFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Place>>> getPlacesByType(String type) async {
    try {
      final places = await localDataSource.getAllPlaces();
      final filteredPlaces = places
          .where((place) => place.type.toLowerCase() == type.toLowerCase())
          .toList();
      return Right(filteredPlaces);
    } on AssetLoadException catch (e) {
      return Left(AssetLoadFailure(e.message));
    } catch (e) {
      return Left(AssetLoadFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Place>>> searchPlaces(String query) async {
    try {
      final places = await localDataSource.getAllPlaces();
      final lowercaseQuery = query.toLowerCase();
      
      final filteredPlaces = places.where((place) {
        return place.name.toLowerCase().contains(lowercaseQuery) ||
            place.nameEn.toLowerCase().contains(lowercaseQuery) ||
            place.description.toLowerCase().contains(lowercaseQuery) ||
            place.descriptionEn.toLowerCase().contains(lowercaseQuery) ||
            place.type.toLowerCase().contains(lowercaseQuery) ||
            place.category.toLowerCase().contains(lowercaseQuery) ||
            place.tags.any((tag) => tag.toLowerCase().contains(lowercaseQuery));
      }).toList();
      
      return Right(filteredPlaces);
    } on AssetLoadException catch (e) {
      return Left(AssetLoadFailure(e.message));
    } catch (e) {
      return Left(AssetLoadFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Place>>> getNearbyPlaces({
    required double latitude,
    required double longitude,
    double radiusInKm = 10.0,
  }) async {
    try {
      final places = await localDataSource.getAllPlaces();
      
      // Filter places within radius using Haversine formula
      final nearbyPlaces = places.where((place) {
        final distance = _calculateDistance(
          latitude,
          longitude,
          place.location.latitude,
          place.location.longitude,
        );
        return distance <= radiusInKm;
      }).toList();
      
      // Sort by distance
      nearbyPlaces.sort((a, b) {
        final distA = _calculateDistance(
          latitude,
          longitude,
          a.location.latitude,
          a.location.longitude,
        );
        final distB = _calculateDistance(
          latitude,
          longitude,
          b.location.latitude,
          b.location.longitude,
        );
        return distA.compareTo(distB);
      });
      
      return Right(nearbyPlaces);
    } on AssetLoadException catch (e) {
      return Left(AssetLoadFailure(e.message));
    } catch (e) {
      return Left(AssetLoadFailure('Unexpected error: ${e.toString()}'));
    }
  }

  /// Calculate distance between two coordinates using Haversine formula
  double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const earthRadius = 6371; // km
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);
    
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_toRadians(lat1)) * math.cos(_toRadians(lat2)) *
        math.sin(dLon / 2) * math.sin(dLon / 2);
    
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadius * c;
  }

  double _toRadians(double degree) {
    return degree * math.pi / 180;
  }
}
