import 'package:equatable/equatable.dart';

abstract class TrailsEvent extends Equatable {
  const TrailsEvent();

  @override
  List<Object?> get props => [];
}

class FetchAllTrails extends TrailsEvent {}

class FilterTrailsByDifficulty extends TrailsEvent {
  final String difficulty;

  const FilterTrailsByDifficulty(this.difficulty);

  @override
  List<Object?> get props => [difficulty];
}

class FilterTrailsByDistance extends TrailsEvent {
  final double minKm;
  final double maxKm;

  const FilterTrailsByDistance(this.minKm, this.maxKm);

  @override
  List<Object?> get props => [minKm, maxKm];
}

class SearchTrails extends TrailsEvent {
  final String query;

  const SearchTrails(this.query);

  @override
  List<Object?> get props => [query];
}

class LoadPremiumTrails extends TrailsEvent {}

class RefreshTrails extends TrailsEvent {}
