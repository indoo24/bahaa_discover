import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/trail.dart';
import '../../domain/repositories/trails_repository.dart';
import '../datasources/trails_local_data_source.dart';

class TrailsRepositoryImpl implements TrailsRepository {
  final TrailsLocalDataSource localDataSource;

  TrailsRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Trail>>> getAllTrails() async {
    try {
      final trails = await localDataSource.getAllTrails();
      return Right(trails);
    } on AssetLoadException {
      return const Left(AssetLoadFailure('Failed to load trails asset'));
    } on DataParsingException {
      return const Left(DataParsingFailure('Failed to parse trails data'));
    } catch (e) {
      return Left(CacheFailure('Failed to retrieve trails: $e'));
    }
  }

  @override
  Future<Either<Failure, Trail>> getTrailById(String id) async {
    try {
      final trail = await localDataSource.getTrailById(id);
      return Right(trail);
    } on AssetLoadException {
      return const Left(AssetLoadFailure('Failed to load trails asset'));
    } on DataParsingException {
      return const Left(DataParsingFailure('Failed to parse trail data'));
    } catch (e) {
      return Left(CacheFailure('Failed to retrieve trail: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Trail>>> getTrailsByDifficulty(
      String difficulty) async {
    try {
      final trails = await localDataSource.getAllTrails();
      final filtered =
          trails.where((trail) => trail.difficulty == difficulty).toList();
      return Right(filtered);
    } on AssetLoadException {
      return const Left(AssetLoadFailure('Failed to load trails asset'));
    } on DataParsingException {
      return const Left(DataParsingFailure('Failed to parse trails data'));
    } catch (e) {
      return Left(CacheFailure('Failed to filter trails: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Trail>>> getTrailsByDistance(
      double minKm, double maxKm) async {
    try {
      final trails = await localDataSource.getAllTrails();
      final filtered = trails
          .where((trail) =>
              trail.distanceKm >= minKm && trail.distanceKm <= maxKm)
          .toList();
      return Right(filtered);
    } on AssetLoadException {
      return const Left(AssetLoadFailure('Failed to load trails asset'));
    } on DataParsingException {
      return const Left(DataParsingFailure('Failed to parse trails data'));
    } catch (e) {
      return Left(CacheFailure('Failed to filter trails: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Trail>>> getPremiumTrails() async {
    try {
      final trails = await localDataSource.getAllTrails();
      final filtered = trails.where((trail) => trail.isPremium).toList();
      return Right(filtered);
    } on AssetLoadException {
      return const Left(AssetLoadFailure('Failed to load trails asset'));
    } on DataParsingException {
      return const Left(DataParsingFailure('Failed to parse trails data'));
    } catch (e) {
      return Left(CacheFailure('Failed to filter trails: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Trail>>> searchTrails(String query) async {
    try {
      final trails = await localDataSource.getAllTrails();
      final lowercaseQuery = query.toLowerCase();
      final filtered = trails.where((trail) {
        return trail.name.toLowerCase().contains(lowercaseQuery) ||
            trail.nameEn.toLowerCase().contains(lowercaseQuery) ||
            trail.description.toLowerCase().contains(lowercaseQuery) ||
            trail.tags.any((tag) => tag.toLowerCase().contains(lowercaseQuery));
      }).toList();
      return Right(filtered);
    } on AssetLoadException {
      return const Left(AssetLoadFailure('Failed to load trails asset'));
    } on DataParsingException {
      return const Left(DataParsingFailure('Failed to parse trails data'));
    } catch (e) {
      return Left(CacheFailure('Failed to search trails: $e'));
    }
  }
}
