import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/badge.dart';
import '../../domain/repositories/badges_repository.dart';
import '../datasources/badges_local_data_source.dart';

class BadgesRepositoryImpl implements BadgesRepository {
  final BadgesLocalDataSource localDataSource;

  BadgesRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Badge>>> getAllBadges() async {
    try {
      final badges = await localDataSource.getAllBadges();
      return Right(badges);
    } on AssetLoadException {
      return const Left(AssetLoadFailure('Failed to load badges asset'));
    } on DataParsingException {
      return const Left(DataParsingFailure('Failed to parse badges data'));
    } catch (e) {
      return Left(CacheFailure('Failed to retrieve badges: $e'));
    }
  }

  @override
  Future<Either<Failure, Badge>> getBadgeById(String id) async {
    try {
      final badge = await localDataSource.getBadgeById(id);
      return Right(badge);
    } on AssetLoadException {
      return const Left(AssetLoadFailure('Failed to load badges asset'));
    } on DataParsingException {
      return const Left(DataParsingFailure('Failed to parse badge data'));
    } catch (e) {
      return Left(CacheFailure('Failed to retrieve badge: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Badge>>> getBadgesByCategory(
      String category) async {
    try {
      final badges = await localDataSource.getAllBadges();
      final filtered =
          badges.where((badge) => badge.category == category).toList();
      return Right(filtered);
    } on AssetLoadException {
      return const Left(AssetLoadFailure('Failed to load badges asset'));
    } on DataParsingException {
      return const Left(DataParsingFailure('Failed to parse badges data'));
    } catch (e) {
      return Left(CacheFailure('Failed to filter badges: $e'));
    }
  }

  @override
  Future<Either<Failure, UserProfile>> getUserProfile() async {
    try {
      final profileData = await localDataSource.getUserProfile();
      final profile = UserProfile(
        totalPoints: profileData['totalPoints'] as int,
        earnedBadges:
            (profileData['earnedBadges'] as List).cast<String>().toList(),
        visitedPlaces: profileData['visitedPlaces'] as int,
        completedTrails: profileData['completedTrails'] as int,
        checkIns: profileData['checkIns'] as int,
        consecutiveDays: profileData['consecutiveDays'] as int,
      );
      return Right(profile);
    } catch (e) {
      return Left(CacheFailure('Failed to get user profile: $e'));
    }
  }

  @override
  Future<Either<Failure, UserProfile>> addPoints(
      String action, int points) async {
    try {
      final profileData = await localDataSource.getUserProfile();

      // Add points
      final currentPoints = profileData['totalPoints'] as int;
      profileData['totalPoints'] = currentPoints + points;

      // Update specific stats based on action
      switch (action) {
        case 'visit_place':
          profileData['visitedPlaces'] =
              (profileData['visitedPlaces'] as int) + 1;
          break;
        case 'complete_trail':
          profileData['completedTrails'] =
              (profileData['completedTrails'] as int) + 1;
          break;
        case 'check_in':
          profileData['checkIns'] = (profileData['checkIns'] as int) + 1;
          break;
        case 'daily_open':
          profileData['consecutiveDays'] =
              (profileData['consecutiveDays'] as int) + 1;
          break;
      }

      // Check for new badges earned
      final allBadges = await localDataSource.getAllBadges();
      final earnedBadgeIds =
          (profileData['earnedBadges'] as List).cast<String>().toList();
      final newPoints = profileData['totalPoints'] as int;

      for (final badge in allBadges) {
        if (!earnedBadgeIds.contains(badge.id) &&
            newPoints >= badge.pointsRequired) {
          earnedBadgeIds.add(badge.id);
        }
      }

      profileData['earnedBadges'] = earnedBadgeIds;

      await localDataSource.saveUserProfile(profileData);

      final profile = UserProfile(
        totalPoints: profileData['totalPoints'] as int,
        earnedBadges: earnedBadgeIds,
        visitedPlaces: profileData['visitedPlaces'] as int,
        completedTrails: profileData['completedTrails'] as int,
        checkIns: profileData['checkIns'] as int,
        consecutiveDays: profileData['consecutiveDays'] as int,
      );

      return Right(profile);
    } catch (e) {
      return Left(CacheFailure('Failed to add points: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Badge>>> getEarnedBadges(
      List<String> badgeIds) async {
    try {
      final allBadges = await localDataSource.getAllBadges();
      final earned =
          allBadges.where((badge) => badgeIds.contains(badge.id)).toList();
      return Right(earned);
    } on AssetLoadException {
      return const Left(AssetLoadFailure('Failed to load badges asset'));
    } on DataParsingException {
      return const Left(DataParsingFailure('Failed to parse badges data'));
    } catch (e) {
      return Left(CacheFailure('Failed to get earned badges: $e'));
    }
  }

  @override
  Future<Either<Failure, List<PointsAction>>> getPointsActions() async {
    try {
      final actions = await localDataSource.getPointsActions();
      return Right(actions);
    } on AssetLoadException {
      return const Left(AssetLoadFailure('Failed to load points actions'));
    } on DataParsingException {
      return const Left(DataParsingFailure('Failed to parse points data'));
    } catch (e) {
      return Left(CacheFailure('Failed to get points actions: $e'));
    }
  }
}
