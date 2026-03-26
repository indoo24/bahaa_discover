import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/place_model.dart';

/// Abstract data source for places
/// This defines the contract for data fetching
abstract class PlacesLocalDataSource {
  /// Get all places from mock data
  Future<List<PlaceModel>> getAllPlaces();

  /// Get place by ID from mock data
  Future<PlaceModel> getPlaceById(String id);
}

/// Implementation of PlacesLocalDataSource using mock JSON data
/// TODO: Replace this with PlacesRemoteDataSource when API is ready
class PlacesLocalDataSourceImpl implements PlacesLocalDataSource {
  @override
  Future<List<PlaceModel>> getAllPlaces() async {
    try {
      // Load mock data from assets
      final jsonString = await rootBundle.loadString(AssetConstants.placesData);
      final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
      final placesJson = jsonMap['places'] as List;

      // Convert JSON to PlaceModel list
      return placesJson
          .map((placeJson) => PlaceModel.fromJson(placeJson as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw AssetLoadException('Failed to load places data: ${e.toString()}');
    }
  }

  @override
  Future<PlaceModel> getPlaceById(String id) async {
    try {
      final places = await getAllPlaces();
      final place = places.firstWhere(
        (place) => place.id == id,
        orElse: () => throw AssetLoadException('Place with id $id not found'),
      );
      return place;
    } catch (e) {
      throw AssetLoadException('Failed to get place by id: ${e.toString()}');
    }
  }
}
