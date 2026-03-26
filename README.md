# Bahaa Discover - Al Baha Tourism Guide

A comprehensive Flutter tourism guide application for the Al Baha region in Saudi Arabia, built with **Clean Architecture** and **BLoC state management**.

## 🏗️ Project Architecture

This project follows **Clean Architecture** principles with the following layers:

```
lib/
├── core/                      # Core utilities and shared resources
│   ├── constants/            # App-wide constants
│   ├── error/                # Error handling (Failures & Exceptions)
│   ├── theme/                # App theme and colors
│   ├── usecases/             # Base UseCase class
│   └── widgets/              # Reusable UI widgets
│
├── features/                 # Feature modules
│   ├── places/              # Places feature
│   │   ├── data/
│   │   │   ├── datasources/ # Mock data source
│   │   │   ├── models/      # Data models
│   │   │   └── repositories/# Repository implementation
│   │   ├── domain/
│   │   │   ├── entities/    # Domain entities
│   │   │   ├── repositories/# Repository interfaces
│   │   │   └── usecases/    # Business logic
│   │   └── presentation/
│   │       ├── bloc/        # BLoC (State Management)
│   │       ├── screens/     # UI Screens
│   │       └── widgets/     # Feature-specific widgets
│   │
│   ├── events/              # Events feature (similar structure)
│   ├── families/            # Families/Vendors feature
│   ├── trip_planner/        # Trip planning feature
│   └── profile/             # User profile feature
│
├── app.dart                  # Main app widget
├── injection_container.dart  # Dependency injection setup
└── main.dart                 # App entry point
```

## 📦 Features Implemented

### ✅ Core Layer
- Constants and asset paths
- Theme with green color scheme (Al Baha nature-inspired)
- Error handling (Failures & Exceptions)
- Base UseCase class
- Reusable widgets (Loading, Error, Rating, Category cards)

### ✅ Places Feature
- **Domain Layer**: Place entity, Repository interface, UseCases
- **Data Layer**: PlaceModel, Mock data source, Repository implementation
- **Presentation Layer**: BLoC with events/states, Home screen, Explore screen, Place cards
- **Functionality**: View all places, search, filter by category/type, nearby places

### 🚧 Events Feature
- Domain, Data, and Presentation layers structure created
- Mock data available
- TODO: Complete BLoC and UI screens

### 🚧 Families Feature
- Mock data created
- TODO: Implement domain, data, and presentation layers

## 📊 Mock Data

All mock data is stored in `assets/mock/`:
- `places.json` - 6 tourist places (forests, heritage sites, parks, mountains, markets)
- `events.json` - 5 events (festivals, tours, workshops, sports)
- `families.json` - 4 local vendors/producers (honey, handicrafts, agriculture, coffee)
- `trip_suggestions.json` - 4 pre-planned trip itineraries
- `services.json` - Weather, emergency contacts, quick suggestions

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.9.2 or higher
- Dart 3.0+

### Installation

1. **Install dependencies**
   ```powershell
   flutter pub get
   ```

2. **Run the app**
   ```powershell
   flutter run
   ```

## 📱 Screens

### ✅ Implemented
- **Home Screen**: Weather, quick suggestions, categories grid, featured places
- **Explore Screen**: Search bar, filters, full places list

### 🚧 To Be Implemented
- Place Details Screen
- Events Screen & Event Details
- Families Screen & Family Details
- Trip Planner Screen
- Map Screen
- Profile Screen

## 🎨 Design System

### Color Palette
- **Primary**: Forest Green (#2E7D32) - Inspired by Al Baha forests
- **Secondary**: Light Green (#8BC34A)
- **Accent**: Orange (#FF9800)

## 🔄 Migration from Mock to Real API

The architecture is designed for easy migration:

1. Create `PlacesRemoteDataSource` with API calls
2. Update `PlacesRepositoryImpl` to use remote data source
3. Register new data source in DI
4. **No changes needed in Presentation layer!** ✅

## 📦 Key Dependencies

- `flutter_bloc: ^8.1.3` - State management
- `get_it: ^7.6.4` - Dependency injection  
- `dartz: ^0.10.1` - Functional programming
- `equatable: ^2.0.5` - Value equality
- `go_router: ^13.0.0` - Navigation

---

**Built with ❤️ for Al Baha Region**

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
