import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/event.dart';
import '../../domain/repositories/events_repository.dart';
import '../datasources/events_local_data_source.dart';

class EventsRepositoryImpl implements EventsRepository {
  final EventsLocalDataSource localDataSource;

  EventsRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Event>>> getAllEvents() async {
    try {
      final events = await localDataSource.getAllEvents();
      return Right(events);
    } on AssetLoadException catch (e) {
      return Left(AssetLoadFailure(e.message));
    } catch (e) {
      return Left(AssetLoadFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Event>> getEventById(String id) async {
    try {
      final event = await localDataSource.getEventById(id);
      return Right(event);
    } on AssetLoadException catch (e) {
      return Left(AssetLoadFailure(e.message));
    } catch (e) {
      return Left(AssetLoadFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Event>>> getUpcomingEvents() async {
    try {
      final events = await localDataSource.getAllEvents();
      final now = DateTime.now();
      final upcomingEvents = events
          .where((event) => event.endDate.isAfter(now))
          .toList()
        ..sort((a, b) => a.startDate.compareTo(b.startDate));
      return Right(upcomingEvents);
    } on AssetLoadException catch (e) {
      return Left(AssetLoadFailure(e.message));
    } catch (e) {
      return Left(AssetLoadFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Event>>> getEventsByCategory(String category) async {
    try {
      final events = await localDataSource.getAllEvents();
      final filteredEvents = events
          .where((event) => event.category.toLowerCase() == category.toLowerCase())
          .toList();
      return Right(filteredEvents);
    } on AssetLoadException catch (e) {
      return Left(AssetLoadFailure(e.message));
    } catch (e) {
      return Left(AssetLoadFailure('Unexpected error: ${e.toString()}'));
    }
  }
}
