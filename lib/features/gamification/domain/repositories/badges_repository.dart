import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/badge.dart';

abstract class BadgesRepository {
  Future<Either<Failure, List<Badge>>> getAllBadges();
  Future<Either<Failure, Badge>> getBadgeById(String id);
  Future<Either<Failure, List<Badge>>> getBadgesByCategory(String category);
  Future<Either<Failure, UserProfile>> getUserProfile();
  Future<Either<Failure, UserProfile>> addPoints(String action, int points);
  Future<Either<Failure, List<Badge>>> getEarnedBadges(List<String> badgeIds);
  Future<Either<Failure, List<PointsAction>>> getPointsActions();
}
