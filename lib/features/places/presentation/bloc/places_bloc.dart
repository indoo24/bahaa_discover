import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_all_places.dart';
import '../../domain/usecases/search_places.dart';
import '../../domain/repositories/places_repository.dart';
import 'places_event.dart';
import 'places_state.dart';

/// BLoC for managing places state
class PlacesBloc extends Bloc<PlacesEvent, PlacesState> {
  final GetAllPlaces getAllPlaces;
  final SearchPlaces searchPlaces;
  final PlacesRepository repository;

  PlacesBloc({
    required this.getAllPlaces,
    required this.searchPlaces,
    required this.repository,
  }) : super(const PlacesInitial()) {
    // Register event handlers
    on<FetchAllPlacesEvent>(_onFetchAllPlaces);
    on<SearchPlacesEvent>(_onSearchPlaces);
    on<FilterPlacesByCategoryEvent>(_onFilterByCategory);
    on<FilterPlacesByTypeEvent>(_onFilterByType);
    on<GetNearbyPlacesEvent>(_onGetNearbyPlaces);
    on<RefreshPlacesEvent>(_onRefreshPlaces);
  }

  /// Handle fetch all places event
  Future<void> _onFetchAllPlaces(
    FetchAllPlacesEvent event,
    Emitter<PlacesState> emit,
  ) async {
    emit(const PlacesLoading());

    final result = await getAllPlaces(const NoParams());

    result.fold(
      (failure) => emit(PlacesError(failure.message)),
      (places) {
        if (places.isEmpty) {
          emit(const PlacesEmpty('لا توجد أماكن متاحة'));
        } else {
          emit(PlacesLoaded(places: places));
        }
      },
    );
  }

  /// Handle search places event
  Future<void> _onSearchPlaces(
    SearchPlacesEvent event,
    Emitter<PlacesState> emit,
  ) async {
    if (event.query.isEmpty) {
      add(const FetchAllPlacesEvent());
      return;
    }

    emit(const PlacesLoading());

    final result = await searchPlaces(event.query);

    result.fold(
      (failure) => emit(PlacesError(failure.message)),
      (places) {
        if (places.isEmpty) {
          emit(const PlacesEmpty('لم يتم العثور على نتائج'));
        } else {
          emit(PlacesLoaded(
            places: places,
            filterType: 'search: ${event.query}',
          ));
        }
      },
    );
  }

  /// Handle filter by category event
  Future<void> _onFilterByCategory(
    FilterPlacesByCategoryEvent event,
    Emitter<PlacesState> emit,
  ) async {
    emit(const PlacesLoading());

    final result = await repository.getPlacesByCategory(event.category);

    result.fold(
      (failure) => emit(PlacesError(failure.message)),
      (places) {
        if (places.isEmpty) {
          emit(const PlacesEmpty('لا توجد أماكن في هذا التصنيف'));
        } else {
          emit(PlacesLoaded(
            places: places,
            filterType: 'category: ${event.category}',
          ));
        }
      },
    );
  }

  /// Handle filter by type event
  Future<void> _onFilterByType(
    FilterPlacesByTypeEvent event,
    Emitter<PlacesState> emit,
  ) async {
    emit(const PlacesLoading());

    final result = await repository.getPlacesByType(event.type);

    result.fold(
      (failure) => emit(PlacesError(failure.message)),
      (places) {
        if (places.isEmpty) {
          emit(const PlacesEmpty('لا توجد أماكن من هذا النوع'));
        } else {
          emit(PlacesLoaded(
            places: places,
            filterType: 'type: ${event.type}',
          ));
        }
      },
    );
  }

  /// Handle get nearby places event
  Future<void> _onGetNearbyPlaces(
    GetNearbyPlacesEvent event,
    Emitter<PlacesState> emit,
  ) async {
    emit(const PlacesLoading());

    final result = await repository.getNearbyPlaces(
      latitude: event.latitude,
      longitude: event.longitude,
      radiusInKm: event.radiusInKm,
    );

    result.fold(
      (failure) => emit(PlacesError(failure.message)),
      (places) {
        if (places.isEmpty) {
          emit(const PlacesEmpty('لا توجد أماكن قريبة منك'));
        } else {
          emit(PlacesLoaded(
            places: places,
            filterType: 'nearby',
          ));
        }
      },
    );
  }

  /// Handle refresh places event
  Future<void> _onRefreshPlaces(
    RefreshPlacesEvent event,
    Emitter<PlacesState> emit,
  ) async {
    // Just refetch all places
    add(const FetchAllPlacesEvent());
  }
}
