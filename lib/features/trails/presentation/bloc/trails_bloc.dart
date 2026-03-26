import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_all_trails.dart';
import 'trails_event.dart';
import 'trails_state.dart';

class TrailsBloc extends Bloc<TrailsEvent, TrailsState> {
  final GetAllTrails getAllTrails;

  TrailsBloc({
    required this.getAllTrails,
  }) : super(TrailsInitial()) {
    on<FetchAllTrails>(_onFetchAllTrails);
    on<FilterTrailsByDifficulty>(_onFilterByDifficulty);
    on<FilterTrailsByDistance>(_onFilterByDistance);
    on<SearchTrails>(_onSearchTrails);
    on<LoadPremiumTrails>(_onLoadPremiumTrails);
    on<RefreshTrails>(_onRefreshTrails);
  }

  Future<void> _onFetchAllTrails(
    FetchAllTrails event,
    Emitter<TrailsState> emit,
  ) async {
    emit(TrailsLoading());

    final result = await getAllTrails(NoParams());

    result.fold(
      (failure) => emit(TrailsError(failure.message)),
      (trails) {
        if (trails.isEmpty) {
          emit(const TrailsEmpty('لا توجد مسارات متاحة'));
        } else {
          emit(TrailsLoaded(trails));
        }
      },
    );
  }

  Future<void> _onFilterByDifficulty(
    FilterTrailsByDifficulty event,
    Emitter<TrailsState> emit,
  ) async {
    emit(TrailsLoading());

    final result = await getAllTrails(NoParams());

    result.fold(
      (failure) => emit(TrailsError(failure.message)),
      (trails) {
        final filtered = trails
            .where((trail) => trail.difficulty == event.difficulty)
            .toList();

        if (filtered.isEmpty) {
          emit(const TrailsEmpty('لا توجد مسارات بهذا المستوى'));
        } else {
          emit(TrailsLoaded(filtered, appliedFilter: event.difficulty));
        }
      },
    );
  }

  Future<void> _onFilterByDistance(
    FilterTrailsByDistance event,
    Emitter<TrailsState> emit,
  ) async {
    emit(TrailsLoading());

    final result = await getAllTrails(NoParams());

    result.fold(
      (failure) => emit(TrailsError(failure.message)),
      (trails) {
        final filtered = trails
            .where((trail) =>
                trail.distanceKm >= event.minKm &&
                trail.distanceKm <= event.maxKm)
            .toList();

        if (filtered.isEmpty) {
          emit(const TrailsEmpty('لا توجد مسارات بهذه المسافة'));
        } else {
          emit(TrailsLoaded(filtered,
              appliedFilter: '${event.minKm}-${event.maxKm} km'));
        }
      },
    );
  }

  Future<void> _onSearchTrails(
    SearchTrails event,
    Emitter<TrailsState> emit,
  ) async {
    if (event.query.isEmpty) {
      add(FetchAllTrails());
      return;
    }

    emit(TrailsLoading());

    final result = await getAllTrails(NoParams());

    result.fold(
      (failure) => emit(TrailsError(failure.message)),
      (trails) {
        final lowercaseQuery = event.query.toLowerCase();
        final filtered = trails.where((trail) {
          return trail.name.toLowerCase().contains(lowercaseQuery) ||
              trail.nameEn.toLowerCase().contains(lowercaseQuery) ||
              trail.description.toLowerCase().contains(lowercaseQuery);
        }).toList();

        if (filtered.isEmpty) {
          emit(const TrailsEmpty('لا توجد نتائج للبحث'));
        } else {
          emit(TrailsLoaded(filtered, appliedFilter: 'بحث: ${event.query}'));
        }
      },
    );
  }

  Future<void> _onLoadPremiumTrails(
    LoadPremiumTrails event,
    Emitter<TrailsState> emit,
  ) async {
    emit(TrailsLoading());

    final result = await getAllTrails(NoParams());

    result.fold(
      (failure) => emit(TrailsError(failure.message)),
      (trails) {
        final filtered = trails.where((trail) => trail.isPremium).toList();

        if (filtered.isEmpty) {
          emit(const TrailsEmpty('لا توجد مسارات مميزة'));
        } else {
          emit(TrailsLoaded(filtered, appliedFilter: 'premium'));
        }
      },
    );
  }

  Future<void> _onRefreshTrails(
    RefreshTrails event,
    Emitter<TrailsState> emit,
  ) async {
    add(FetchAllTrails());
  }
}
