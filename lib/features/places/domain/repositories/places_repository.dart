import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/place.dart';

/// Repository interface for Places
/// Defines the contract for data operations
/// Implementation will be in the data layer
abstract class PlacesRepository {
  /// Get all places
  /// Returns Either<Failure, List<Place>>
  /// Left: Failure if something goes wrong
  /// Right: List of places if successful
  Future<Either<Failure, List<Place>>> getAllPlaces();

  /// Get place by ID
  Future<Either<Failure, Place>> getPlaceById(String id);

  /// Get places by category
  Future<Either<Failure, List<Place>>> getPlacesByCategory(String category);

  /// Get places by type
  Future<Either<Failure, List<Place>>> getPlacesByType(String type);

  /// Search places by query
  Future<Either<Failure, List<Place>>> searchPlaces(String query);

  /// Get nearby places based on user location
  Future<Either<Failure, List<Place>>> getNearbyPlaces({
    required double latitude,
    required double longitude,
    double radiusInKm = 10.0,
  });
}
