import 'package:equatable/equatable.dart';
import '../../domain/entities/trail.dart';

abstract class TrailsState extends Equatable {
  const TrailsState();

  @override
  List<Object?> get props => [];
}

class TrailsInitial extends TrailsState {}

class TrailsLoading extends TrailsState {}

class TrailsLoaded extends TrailsState {
  final List<Trail> trails;
  final String? appliedFilter;

  const TrailsLoaded(this.trails, {this.appliedFilter});

  @override
  List<Object?> get props => [trails, appliedFilter];
}

class TrailsEmpty extends TrailsState {
  final String message;

  const TrailsEmpty(this.message);

  @override
  List<Object?> get props => [message];
}

class TrailsError extends TrailsState {
  final String message;

  const TrailsError(this.message);

  @override
  List<Object?> get props => [message];
}
