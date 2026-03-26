import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/event_model.dart';

abstract class EventsLocalDataSource {
  Future<List<EventModel>> getAllEvents();
  Future<EventModel> getEventById(String id);
}

class EventsLocalDataSourceImpl implements EventsLocalDataSource {
  @override
  Future<List<EventModel>> getAllEvents() async {
    try {
      final jsonString = await rootBundle.loadString(AssetConstants.eventsData);
      final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
      final eventsJson = jsonMap['events'] as List;
      
      return eventsJson
          .map((eventJson) => EventModel.fromJson(eventJson as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw AssetLoadException('Failed to load events data: ${e.toString()}');
    }
  }

  @override
  Future<EventModel> getEventById(String id) async {
    try {
      final events = await getAllEvents();
      return events.firstWhere(
        (event) => event.id == id,
        orElse: () => throw AssetLoadException('Event with id $id not found'),
      );
    } catch (e) {
      throw AssetLoadException('Failed to get event by id: ${e.toString()}');
    }
  }
}

extension on EventModel {
  get id => null;
}
