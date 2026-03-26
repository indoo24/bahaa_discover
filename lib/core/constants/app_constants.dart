/// Application-wide constants
class AppConstants {
  // App Info
  static const String appName = 'Bahaa Discover';
  static const String appVersion = '1.0.0';
  
  // Region Info
  static const String regionName = 'Al Baha';
  static const String regionNameAr = 'الباحة';
  
  // Default Location (Al Baha coordinates)
  static const double defaultLatitude = 20.0129;
  static const double defaultLongitude = 41.4677;
  
  // API Keys (for future use)
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_KEY';
  
  // Pagination
  static const int itemsPerPage = 10;
  
  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 24);
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 800);
}

/// Mock data asset paths
class AssetConstants {
  static const String mockBasePath = 'assets/mock/';
  static const String placesData = '${mockBasePath}places.json';
  static const String eventsData = '${mockBasePath}events.json';
  static const String familiesData = '${mockBasePath}families.json';
  static const String servicesData = '${mockBasePath}services.json';
  static const String tripSuggestionsData = '${mockBasePath}trip_suggestions.json';
  static const String trailsData = '${mockBasePath}trails.json';
  static const String badgesData = '${mockBasePath}badges.json';
  static const String adsData = '${mockBasePath}ads.json';
  static const String hotelsToursData = '${mockBasePath}hotels_tours.json';
  static const String guidesData = '${mockBasePath}guides.json';
}
