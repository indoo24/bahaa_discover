# 🎯 Bahaa Discover - Complete Project Structure Documentation

## 📋 Project Summary

A complete Flutter MVP application for Al Baha tourism guide using:
- ✅ **Clean Architecture** (Domain, Data, Presentation layers)
- ✅ **BLoC State Management** (Events & States pattern)
- ✅ **Mock Data** (JSON files in assets)
- ✅ **Dependency Injection** (get_it)
- ✅ **Production-Ready Structure** (Easy to scale and migrate to real API)

---

## 📁 Complete File Structure

```
bahaa_discover/
│
├── assets/
│   ├── mock/                                    # Mock JSON data
│   │   ├── places.json                         # 6 tourist places
│   │   ├── events.json                         # 5 events
│   │   ├── families.json                       # 4 local vendors
│   │   ├── trip_suggestions.json               # 4 trip itineraries
│   │   └── services.json                       # Weather, contacts, suggestions
│   └── images/                                  # Image assets (placeholder)
│
├── lib/
│   ├── core/                                    # ✅ CORE LAYER
│   │   ├── constants/
│   │   │   └── app_constants.dart              # App & mock data constants
│   │   ├── error/
│   │   │   ├── exceptions.dart                 # Exception classes
│   │   │   └── failures.dart                   # Failure classes (with Equatable)
│   │   ├── theme/
│   │   │   ├── app_colors.dart                 # Green-themed color palette
│   │   │   └── app_theme.dart                  # Material theme configuration
│   │   ├── usecases/
│   │   │   └── usecase.dart                    # Base UseCase class
│   │   └── widgets/
│   │       ├── app_error_widget.dart           # Error display widget
│   │       ├── app_loading_widget.dart         # Loading indicator
│   │       ├── category_card.dart              # Category grid item
│   │       └── rating_stars.dart               # Star rating display
│   │
│   ├── features/                                # ✅ FEATURES
│   │   │
│   │   ├── places/                             # ✅ PLACES FEATURE (Complete)
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   │   └── places_local_data_source.dart
│   │   │   │   ├── models/
│   │   │   │   │   └── place_model.dart        # JSON serialization
│   │   │   │   └── repositories/
│   │   │   │       └── places_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── place.dart              # Place entity
│   │   │   │   ├── repositories/
│   │   │   │   │   └── places_repository.dart  # Interface
│   │   │   │   └── usecases/
│   │   │   │       ├── get_all_places.dart
│   │   │   │       ├── get_place_by_id.dart
│   │   │   │       └── search_places.dart
│   │   │   └── presentation/
│   │   │       ├── bloc/
│   │   │       │   ├── places_bloc.dart        # BLoC implementation
│   │   │       │   ├── places_event.dart       # 6 events defined
│   │   │       │   └── places_state.dart       # 5 states defined
│   │   │       ├── screens/
│   │   │       │   ├── home_screen.dart        # Main home screen
│   │   │       │   └── explore_screen.dart     # Search & filter screen
│   │   │       └── widgets/
│   │   │           └── place_card.dart         # Place list item
│   │   │
│   │   ├── events/                             # 🚧 EVENTS FEATURE (Partial)
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   │   └── events_local_data_source.dart
│   │   │   │   ├── models/
│   │   │   │   │   └── event_model.dart
│   │   │   │   └── repositories/
│   │   │   │       └── events_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── event.dart
│   │   │   │   └── repositories/
│   │   │   │       └── events_repository.dart
│   │   │   └── presentation/
│   │   │       └── [TODO: BLoC, screens, widgets]
│   │   │
│   │   ├── families/                           # 📝 FAMILIES FEATURE (Mock data only)
│   │   ├── trip_planner/                       # 📝 TODO
│   │   ├── map/                                # 📝 TODO
│   │   └── profile/                            # 📝 TODO
│   │
│   ├── app.dart                                 # ✅ Main app widget with BLoC providers
│   ├── injection_container.dart                 # ✅ Dependency injection (get_it)
│   └── main.dart                                # ✅ App entry point
│
├── pubspec.yaml                                 # ✅ Updated with all dependencies
└── README.md                                    # ✅ Complete documentation

```

---

## 🎯 Implementation Status

### ✅ Fully Implemented

#### 1. **Core Layer**
- [x] Constants (app info, default location, asset paths)
- [x] Error handling (6 failure types, 6 exception types)
- [x] Theme (green color palette, complete Material theme)
- [x] Base UseCase class with Either<Failure, Type>
- [x] Reusable widgets (4 widgets)

#### 2. **Places Feature** (100% Complete)
- [x] Domain layer
  - Place entity with location
  - Repository interface with 6 methods
  - 3 use cases
- [x] Data layer
  - PlaceModel with JSON serialization
  - Mock data source (reads from assets)
  - Repository implementation with filtering & search
- [x] Presentation layer
  - PlacesBloc with 6 events & 5 states
  - Home screen (weather, suggestions, categories, places list)
  - Explore screen (search, filters, full list)
  - PlaceCard widget

#### 3. **App Infrastructure**
- [x] Dependency injection (get_it)
- [x] Main app with BLoC providers
- [x] Entry point with async initialization

### 🚧 Partially Implemented

#### 4. **Events Feature** (40% Complete)
- [x] Domain layer (entity, repository interface)
- [x] Data layer (model, data source, repository impl)
- [ ] Presentation layer (BLoC, screens, widgets)

### 📝 Mock Data Only

#### 5. **Other Features** (Mock data created, no code yet)
- Families/Vendors
- Trip Planner
- Services (weather, contacts)

---

## 🗂️ Mock Data Structure

### places.json (6 items)
```json
{
  "places": [
    {
      "id": "1",
      "name": "غابة رغدان",
      "type": "forest",
      "rating": 4.8,
      "location": { "latitude": 20.0129, "longitude": 41.4677 },
      "facilities": ["parking", "restrooms", "picnic_areas"],
      "isOpen": true,
      ...
    }
  ]
}
```

**Types included**: forest, heritage, park, mountain, market

### events.json (5 items)
```json
{
  "events": [
    {
      "id": "1",
      "title": "مهرجان صيف الباحة",
      "category": "festival",
      "startDate": "2025-07-01T00:00:00Z",
      "badges": ["family_event", "cultural", "free_entry"],
      ...
    }
  ]
}
```

**Categories**: festival, exhibition, tour, sports, workshop

### families.json (4 items)
```json
{
  "families": [
    {
      "id": "1",
      "name": "عائلة الغامدي للعسل الطبيعي",
      "category": "honey",
      "rating": 4.9,
      "products": [...],
      "verified": true,
      ...
    }
  ]
}
```

**Categories**: honey, handicrafts, agriculture, coffee

### trip_suggestions.json (4 itineraries)
- One day trip: Nature tour
- Two days trip: Heritage & Nature
- Family trip: Fun for everyone
- Adventure trip: Mountain climbing

---

## 🔌 Dependencies Installed

```yaml
dependencies:
  # State Management
  flutter_bloc: ^8.1.3          ✅ Installed
  equatable: ^2.0.5              ✅ Installed
  
  # Dependency Injection  
  get_it: ^7.6.4                 ✅ Installed
  
  # Functional Programming
  dartz: ^0.10.1                 ✅ Installed
  
  # Navigation
  go_router: ^13.0.0             ✅ Installed (to be implemented)
  
  # Network (for future API)
  dio: ^5.4.0                    ✅ Installed
  
  # Storage (for future caching)
  shared_preferences: ^2.2.2     ✅ Installed
  hive: ^2.2.3                   ✅ Installed
  hive_flutter: ^1.1.0           ✅ Installed
  
  # Maps & Location
  google_maps_flutter: ^2.5.0    ✅ Installed
  geolocator: ^10.1.0            ✅ Installed
  geocoding: ^2.1.1              ✅ Installed
  
  # UI Components
  cached_network_image: ^3.3.0   ✅ Installed
  shimmer: ^3.0.0                ✅ Installed
  carousel_slider: ^4.2.1        ✅ Installed
  smooth_page_indicator: ^1.1.0  ✅ Installed
  
  # Utilities
  intl: ^0.19.0                  ✅ Installed
  url_launcher: ^6.2.2           ✅ Installed
  share_plus: ^7.2.1             ✅ Installed
```

---

## 🎨 Design Tokens

### Colors
```dart
// Primary - Forest Green theme
Primary: #2E7D32
PrimaryLight: #60AD5E  
PrimaryDark: #005005

// Secondary
Secondary: #8BC34A
SecondaryLight: #BEF67A
SecondaryDark: #5A9216

// Accent
Accent: #FF9800 (Orange)

// Category Colors
Forest: #1B5E20
Heritage: #6D4C41
Park: #43A047
Restaurant: #E64A19
Hotel: #1976D2
Activity: #7B1FA2
```

### Typography
```dart
displayLarge: 32px, bold
displayMedium: 28px, bold
displaySmall: 24px, bold
headlineMedium: 20px, w600
titleLarge: 16px, w600
bodyLarge: 16px
bodyMedium: 14px
bodySmall: 12px
```

---

## 🚀 How to Run

1. **Install dependencies** (Already done ✅)
   ```bash
   flutter pub get
   ```

2. **Run on device/emulator**
   ```bash
   flutter run
   ```

3. **Expected screens**:
   - Home screen with weather, categories, and places
   - Explore screen with search and filters
   - Pull-to-refresh functionality
   - Bottom navigation (only Home and Explore work currently)

---

## 📝 Next Steps to Complete the App

### Immediate (High Priority)
1. **Complete Events Feature**
   - Create EventsBloc (similar to PlacesBloc)
   - Create EventsScreen with upcoming events list
   - Create EventDetailsScreen with registration info

2. **Implement Families Feature**
   - Create full domain/data/presentation structure
   - Create FamiliesScreen with vendor list
   - Create FamilyDetailsScreen with products

3. **Add Place Details Screen**
   - Image gallery with carousel
   - Full description & facilities
   - Location map preview
   - Action buttons (directions, share, save)

4. **Implement Navigation**
   - Setup GoRouter with named routes
   - Configure deep linking
   - Add route transitions

### Medium Priority
5. **Map Feature**
   - Integrate Google Maps
   - Show all places as markers
   - Current location tracking
   - Route planning

6. **Trip Planner**
   - Display suggested trips
   - Custom trip builder
   - Save custom trips

7. **Profile Feature**
   - User info (mock for now)
   - Saved places/events
   - Badges system
   - Statistics (places visited, events attended)

### Low Priority
8. **Enhancements**
   - Add splash screen
   - Implement shimmer loading
   - Add animations
   - Create onboarding flow
   - Add Arabic/English toggle
   - Implement dark theme

---

## 🔄 API Migration Guide

When ready to connect to real API:

### Step 1: Create API Client
```dart
// lib/core/network/api_client.dart
class ApiClient {
  final Dio dio;
  
  ApiClient(this.dio) {
    dio.options.baseUrl = 'https://api.albaha.sa/v1/';
    dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }
}
```

### Step 2: Create Remote Data Source
```dart
// lib/features/places/data/datasources/places_remote_data_source.dart
class PlacesRemoteDataSource {
  final ApiClient apiClient;
  
  Future<List<PlaceModel>> getAllPlaces() async {
    final response = await apiClient.dio.get('/places');
    return (response.data as List)
        .map((json) => PlaceModel.fromJson(json))
        .toList();
  }
}
```

### Step 3: Update Repository
```dart
class PlacesRepositoryImpl {
  final PlacesRemoteDataSource remoteDataSource;
  final PlacesLocalDataSource localDataSource; // For caching
  
  Future<Either<Failure, List<Place>>> getAllPlaces() async {
    try {
      final places = await remoteDataSource.getAllPlaces();
      // Cache locally
      await localDataSource.cachePlaces(places);
      return Right(places);
    } on ServerException catch (e) {
      // Try to load from cache
      try {
        final cachedPlaces = await localDataSource.getCachedPlaces();
        return Right(cachedPlaces);
      } catch (_) {
        return Left(ServerFailure(e.message));
      }
    }
  }
}
```

### Step 4: Update DI
```dart
// injection_container.dart
sl.registerLazySingleton(() => ApiClient(sl()));
sl.registerLazySingleton(() => Dio());
sl.registerLazySingleton<PlacesRemoteDataSource>(
  () => PlacesRemoteDataSourceImpl(sl()),
);
```

**Important**: No changes needed in:
- Domain layer ✅
- Presentation layer (BLoC, Screens, Widgets) ✅
- Use cases ✅

Only Data layer changes!

---

## ✅ What Makes This Architecture Good

1. **SOLID Principles**
   - Single Responsibility
   - Open/Closed  
   - Liskov Substitution
   - Interface Segregation
   - Dependency Inversion

2. **Clean Architecture Benefits**
   - Testable (each layer can be tested independently)
   - Maintainable (changes in one layer don't affect others)
   - Scalable (easy to add new features)
   - Technology Independent (can swap data sources)

3. **BLoC Pattern Benefits**
   - Predictable state management
   - Separation of business logic from UI
   - Easy to test
   - Reactive programming

4. **Dependency Injection**
   - Loose coupling
   - Easy mocking for tests
   - Single source of truth for dependencies

---

## 🎓 Learning Resources

To understand the architecture better:
- Clean Architecture: https://blog.cleancoder.com/
- BLoC Pattern: https://bloclibrary.dev/
- Flutter DDD: https://resocoder.com/flutter-clean-architecture-tdd/

---

**Generated on**: December 9, 2025
**Status**: MVP Complete - Ready for Extension
**Next Sprint**: Complete remaining features (Events, Families, Details screens)
