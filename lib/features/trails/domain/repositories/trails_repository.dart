import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/trail.dart';

abstract class TrailsRepository {
  Future<Either<Failure, List<Trail>>> getAllTrails();
  Future<Either<Failure, Trail>> getTrailById(String id);
  Future<Either<Failure, List<Trail>>> getTrailsByDifficulty(String difficulty);
  Future<Either<Failure, List<Trail>>> getTrailsByDistance(
      double minKm, double maxKm);
  Future<Either<Failure, List<Trail>>> getPremiumTrails();
  Future<Either<Failure, List<Trail>>> searchTrails(String query);
}
