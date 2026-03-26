import 'package:equatable/equatable.dart';
import '../../domain/entities/place.dart';

/// States for Places Bloc
abstract class PlacesState extends Equatable {
  const PlacesState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class PlacesInitial extends PlacesState {
  const PlacesInitial();
}

/// Loading state
class PlacesLoading extends PlacesState {
  const PlacesLoading();
}

/// Loaded state with places
class PlacesLoaded extends PlacesState {
  final List<Place> places;
  final String? filterType; // To track current filter

  const PlacesLoaded({
    required this.places,
    this.filterType,
  });

  @override
  List<Object?> get props => [places, filterType];
}

/// Error state
class PlacesError extends PlacesState {
  final String message;

  const PlacesError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Empty state (no results found)
class PlacesEmpty extends PlacesState {
  final String message;

  const PlacesEmpty(this.message);

  @override
  List<Object?> get props => [message];
}
