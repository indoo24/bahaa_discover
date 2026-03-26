import 'package:equatable/equatable.dart';

abstract class EventsEvent extends Equatable {
  const EventsEvent();

  @override
  List<Object?> get props => [];
}

class FetchAllEvents extends EventsEvent {}

class FilterEventsByCategory extends EventsEvent {
  final String? category;

  const FilterEventsByCategory(this.category);

  @override
  List<Object?> get props => [category];
}

class SearchEvents extends EventsEvent {
  final String query;

  const SearchEvents(this.query);

  @override
  List<Object?> get props => [query];
}

class RefreshEvents extends EventsEvent {}
