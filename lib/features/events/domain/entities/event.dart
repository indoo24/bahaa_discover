import 'package:equatable/equatable.dart';

/// Domain entity for Event
class Event extends Equatable {
  final String id;
  final String title;
  final String titleEn;
  final String description;
  final String descriptionEn;
  final DateTime startDate;
  final DateTime endDate;
  final String image;
  final List<String> images;
  final EventLocation location;
  final String category;
  final List<String> badges;
  final String organizer;
  final String organizerEn;
  final bool registrationRequired;
  final String entryFee;
  final String entryFeeEn;
  final String contactPhone;
  final String contactEmail;
  final List<String> tags;

  const Event({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.description,
    required this.descriptionEn,
    required this.startDate,
    required this.endDate,
    required this.image,
    required this.images,
    required this.location,
    required this.category,
    required this.badges,
    required this.organizer,
    required this.organizerEn,
    required this.registrationRequired,
    required this.entryFee,
    required this.entryFeeEn,
    required this.contactPhone,
    required this.contactEmail,
    required this.tags,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        titleEn,
        description,
        descriptionEn,
        startDate,
        endDate,
        image,
        images,
        location,
        category,
        badges,
        organizer,
        organizerEn,
        registrationRequired,
        entryFee,
        entryFeeEn,
        contactPhone,
        contactEmail,
        tags,
      ];
}

class EventLocation extends Equatable {
  final double latitude;
  final double longitude;
  final String address;
  final String addressEn;
  final String venue;
  final String venueEn;

  const EventLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.addressEn,
    required this.venue,
    required this.venueEn,
  });

  @override
  List<Object?> get props => [latitude, longitude, address, addressEn, venue, venueEn];
}
