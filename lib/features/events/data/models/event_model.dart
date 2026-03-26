import '../../domain/entities/event.dart';

/// Data model for Event
class EventModel extends Event {
  const EventModel({
    required super.id,
    required super.title,
    required super.titleEn,
    required super.description,
    required super.descriptionEn,
    required super.startDate,
    required super.endDate,
    required super.image,
    required super.images,
    required super.location,
    required super.category,
    required super.badges,
    required super.organizer,
    required super.organizerEn,
    required super.registrationRequired,
    required super.entryFee,
    required super.entryFeeEn,
    required super.contactPhone,
    required super.contactEmail,
    required super.tags,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'] as String,
      title: json['title'] as String,
      titleEn: json['titleEn'] as String,
      description: json['description'] as String,
      descriptionEn: json['descriptionEn'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      image: json['image'] as String,
      images: List<String>.from(json['images'] as List),
      location: EventLocationModel.fromJson(json['location'] as Map<String, dynamic>),
      category: json['category'] as String,
      badges: List<String>.from(json['badges'] as List),
      organizer: json['organizer'] as String,
      organizerEn: json['organizerEn'] as String,
      registrationRequired: json['registrationRequired'] as bool,
      entryFee: json['entryFee'] as String,
      entryFeeEn: json['entryFeeEn'] as String,
      contactPhone: json['contactPhone'] as String,
      contactEmail: json['contactEmail'] as String,
      tags: List<String>.from(json['tags'] as List),
    );
  }
}

class EventLocationModel extends EventLocation {
  const EventLocationModel({
    required super.latitude,
    required super.longitude,
    required super.address,
    required super.addressEn,
    required super.venue,
    required super.venueEn,
  });

  factory EventLocationModel.fromJson(Map<String, dynamic> json) {
    return EventLocationModel(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      address: json['address'] as String,
      addressEn: json['addressEn'] as String,
      venue: json['venue'] as String,
      venueEn: json['venueEn'] as String,
    );
  }
}
