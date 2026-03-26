import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_all_events.dart';
import 'events_event.dart';
import 'events_state.dart';

class EventsBloc extends Bloc<EventsEvent, EventsState> {
  final GetAllEvents getAllEvents;

  EventsBloc({required this.getAllEvents}) : super(EventsInitial()) {
    on<FetchAllEvents>(_onFetchAllEvents);
    on<FilterEventsByCategory>(_onFilterEventsByCategory);
    on<SearchEvents>(_onSearchEvents);
    on<RefreshEvents>(_onRefreshEvents);
  }

  Future<void> _onFetchAllEvents(
    FetchAllEvents event,
    Emitter<EventsState> emit,
  ) async {
    emit(EventsLoading());

    final result = await getAllEvents();

    result.fold(
      (failure) => emit(EventsError(failure.message)),
      (events) {
        if (events.isEmpty) {
          emit(EventsEmpty());
        } else {
          emit(EventsLoaded(events));
        }
      },
    );
  }

  Future<void> _onFilterEventsByCategory(
    FilterEventsByCategory event,
    Emitter<EventsState> emit,
  ) async {
    emit(EventsLoading());

    final result = await getAllEvents();

    result.fold(
      (failure) => emit(EventsError(failure.message)),
      (allEvents) {
        if (event.category == null || event.category == 'all') {
          emit(EventsLoaded(allEvents));
        } else {
          final filtered = allEvents
              .where((e) => e.category.toLowerCase() == event.category!.toLowerCase())
              .toList();
          
          if (filtered.isEmpty) {
            emit(EventsEmpty());
          } else {
            emit(EventsLoaded(filtered, appliedFilter: event.category));
          }
        }
      },
    );
  }

  Future<void> _onSearchEvents(
    SearchEvents event,
    Emitter<EventsState> emit,
  ) async {
    if (event.query.isEmpty) {
      add(FetchAllEvents());
      return;
    }

    emit(EventsLoading());

    final result = await getAllEvents();

    result.fold(
      (failure) => emit(EventsError(failure.message)),
      (allEvents) {
        final searchQuery = event.query.toLowerCase();
        final filtered = allEvents.where((e) {
          return e.title.toLowerCase().contains(searchQuery) ||
              e.titleEn.toLowerCase().contains(searchQuery) ||
              e.description.toLowerCase().contains(searchQuery);
        }).toList();

        if (filtered.isEmpty) {
          emit(EventsEmpty());
        } else {
          emit(EventsLoaded(filtered));
        }
      },
    );
  }

  Future<void> _onRefreshEvents(
    RefreshEvents event,
    Emitter<EventsState> emit,
  ) async {
    add(FetchAllEvents());
  }
}
