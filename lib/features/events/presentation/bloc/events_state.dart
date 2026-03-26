import 'package:equatable/equatable.dart';
import '../../domain/entities/event.dart';

abstract class EventsState extends Equatable {
  const EventsState();

  @override
  List<Object?> get props => [];
}

class EventsInitial extends EventsState {}

class EventsLoading extends EventsState {}

class EventsLoaded extends EventsState {
  final List<Event> events;
  final String? appliedFilter;

  const EventsLoaded(this.events, {this.appliedFilter});

  @override
  List<Object?> get props => [events, appliedFilter];
}

class EventsEmpty extends EventsState {}

class EventsError extends EventsState {
  final String message;

  const EventsError(this.message);

  @override
  List<Object> get props => [message];
}
