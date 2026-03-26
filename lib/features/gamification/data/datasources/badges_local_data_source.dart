import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/badge_model.dart';

abstract class BadgesLocalDataSource {
  Future<List<BadgeModel>> getAllBadges();
  Future<BadgeModel> getBadgeById(String id);
  Future<List<PointsActionModel>> getPointsActions();
  Future<Map<String, dynamic>> getUserProfile();
  Future<void> saveUserProfile(Map<String, dynamic> profile);
}

class BadgesLocalDataSourceImpl implements BadgesLocalDataSource {
  final SharedPreferences sharedPreferences;

  BadgesLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<BadgeModel>> getAllBadges() async {
    try {
      final jsonString =
          await rootBundle.loadString(AssetConstants.badgesData);
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      final List<dynamic> badgesJson = jsonMap['badges'];

      return badgesJson
          .map((json) => BadgeModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to load badges: $e');
    }
  }

  @override
  Future<BadgeModel> getBadgeById(String id) async {
    final badges = await getAllBadges();
    return badges.firstWhere(
      (badge) => badge.id == id,
      orElse: () => throw Exception('Badge not found'),
    );
  }

  @override
  Future<List<PointsActionModel>> getPointsActions() async {
    try {
      final jsonString =
          await rootBundle.loadString(AssetConstants.badgesData);
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      final List<dynamic> actionsJson = jsonMap['pointsActions'];

      return actionsJson
          .map((json) =>
              PointsActionModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to load points actions: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> getUserProfile() async {
    final profileString = sharedPreferences.getString('user_profile');

    if (profileString == null) {
      // Return default profile
      return {
        'totalPoints': 0,
        'earnedBadges': <String>[],
        'visitedPlaces': 0,
        'completedTrails': 0,
        'checkIns': 0,
        'consecutiveDays': 0,
      };
    }

    return json.decode(profileString) as Map<String, dynamic>;
  }

  @override
  Future<void> saveUserProfile(Map<String, dynamic> profile) async {
    await sharedPreferences.setString('user_profile', json.encode(profile));
  }
}
