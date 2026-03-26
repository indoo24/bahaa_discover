import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/trail_model.dart';

abstract class TrailsLocalDataSource {
  Future<List<TrailModel>> getAllTrails();
  Future<TrailModel> getTrailById(String id);
}

class TrailsLocalDataSourceImpl implements TrailsLocalDataSource {
  @override
  Future<List<TrailModel>> getAllTrails() async {
    try {
      final jsonString = await rootBundle.loadString(AssetConstants.trailsData);
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      final List<dynamic> trailsJson = jsonMap['trails'];

      return trailsJson
          .map((json) => TrailModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to load trails: $e');
    }
  }

  @override
  Future<TrailModel> getTrailById(String id) async {
    final trails = await getAllTrails();
    return trails.firstWhere(
      (trail) => trail.id == id,
      orElse: () => throw Exception('Trail not found'),
    );
  }
}
