import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Features - Places
import 'features/places/data/datasources/places_local_data_source.dart';
import 'features/places/data/repositories/places_repository_impl.dart';
import 'features/places/domain/repositories/places_repository.dart';
import 'features/places/domain/usecases/get_all_places.dart';
import 'features/places/domain/usecases/get_place_by_id.dart';
import 'features/places/domain/usecases/search_places.dart';
import 'features/places/presentation/bloc/places_bloc.dart';

// Features - Events
import 'features/events/data/datasources/events_local_data_source.dart';
import 'features/events/data/repositories/events_repository_impl.dart';
import 'features/events/domain/repositories/events_repository.dart';
import 'features/events/domain/usecases/get_all_events.dart';
import 'features/events/presentation/bloc/events_bloc.dart';

// Features - Trails
import 'features/trails/data/datasources/trails_local_data_source.dart';
import 'features/trails/data/repositories/trails_repository_impl.dart';
import 'features/trails/domain/repositories/trails_repository.dart';
import 'features/trails/domain/usecases/get_all_trails.dart';
import 'features/trails/domain/usecases/get_trail_by_id.dart';
import 'features/trails/presentation/bloc/trails_bloc.dart';

// Features - Gamification
import 'features/gamification/data/datasources/badges_local_data_source.dart';
import 'features/gamification/data/repositories/badges_repository_impl.dart';
import 'features/gamification/domain/repositories/badges_repository.dart';
import 'features/gamification/presentation/bloc/badges_bloc.dart';

final sl = GetIt.instance; // Service Locator

/// Initialize all dependencies
/// This function should be called in main() before runApp()
Future<void> init() async {
  //! Features - Places
  
  // Bloc
  sl.registerFactory(
    () => PlacesBloc(
      getAllPlaces: sl(),
      searchPlaces: sl(),
      repository: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllPlaces(sl()));
  sl.registerLazySingleton(() => GetPlaceById(sl()));
  sl.registerLazySingleton(() => SearchPlaces(sl()));

  // Repository
  sl.registerLazySingleton<PlacesRepository>(
    () => PlacesRepositoryImpl(
      localDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<PlacesLocalDataSource>(
    () => PlacesLocalDataSourceImpl(),
  );

  //! Features - Events
  
  // Bloc
  sl.registerFactory(
    () => EventsBloc(
      getAllEvents: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllEvents(sl()));

  // Repository
  sl.registerLazySingleton<EventsRepository>(
    () => EventsRepositoryImpl(
      localDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<EventsLocalDataSource>(
    () => EventsLocalDataSourceImpl(),
  );

  //! Features - Trails
  
  // Bloc
  sl.registerFactory(
    () => TrailsBloc(
      getAllTrails: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllTrails(sl()));
  sl.registerLazySingleton(() => GetTrailById(sl()));

  // Repository
  sl.registerLazySingleton<TrailsRepository>(
    () => TrailsRepositoryImpl(
      localDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<TrailsLocalDataSource>(
    () => TrailsLocalDataSourceImpl(),
  );

  //! Features - Gamification
  
  // Bloc
  sl.registerFactory(
    () => BadgesBloc(
      repository: sl(),
    ),
  );

  // Repository
  sl.registerLazySingleton<BadgesRepository>(
    () => BadgesRepositoryImpl(
      localDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<BadgesLocalDataSource>(
    () => BadgesLocalDataSourceImpl(
      sharedPreferences: sl(),
    ),
  );

  //! External Dependencies
  
  // SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
}

