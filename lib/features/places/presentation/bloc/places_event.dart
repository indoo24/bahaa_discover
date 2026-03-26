import 'package:equatable/equatable.dart';

/// Events for Places Bloc
abstract class PlacesEvent extends Equatable {
  const PlacesEvent();

  @override
  List<Object?> get props => [];
}

/// Event to fetch all places
class FetchAllPlacesEvent extends PlacesEvent {
  const FetchAllPlacesEvent();
}

/// Event to search places
class SearchPlacesEvent extends PlacesEvent {
  final String query;

  const SearchPlacesEvent(this.query);

  @override
  List<Object?> get props => [query];
}

/// Event to filter places by category
class FilterPlacesByCategoryEvent extends PlacesEvent {
  final String category;

  const FilterPlacesByCategoryEvent(this.category);

  @override
  List<Object?> get props => [category];
}

/// Event to filter places by type
class FilterPlacesByTypeEvent extends PlacesEvent {
  final String type;

  const FilterPlacesByTypeEvent(this.type);

  @override
  List<Object?> get props => [type];
}

/// Event to get nearby places
class GetNearbyPlacesEvent extends PlacesEvent {
  final double latitude;
  final double longitude;
  final double radiusInKm;

  const GetNearbyPlacesEvent({
    required this.latitude,
    required this.longitude,
    this.radiusInKm = 10.0,
  });

  @override
  List<Object?> get props => [latitude, longitude, radiusInKm];
}

/// Event to refresh places
class RefreshPlacesEvent extends PlacesEvent {
  const RefreshPlacesEvent();
}
