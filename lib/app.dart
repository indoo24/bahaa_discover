import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/places/presentation/bloc/places_bloc.dart';
import 'features/events/presentation/bloc/events_bloc.dart';
import 'features/trails/presentation/bloc/trails_bloc.dart';
import 'features/gamification/presentation/bloc/badges_bloc.dart';
import 'features/splash/presentation/splash_screen.dart';
import 'injection_container.dart' as di;

class BahaaDiscoverApp extends StatelessWidget {
  const BahaaDiscoverApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Places Bloc
        BlocProvider(
          create: (context) => di.sl<PlacesBloc>(),
        ),
        // Events Bloc
        BlocProvider(
          create: (context) => di.sl<EventsBloc>(),
        ),
        // Trails Bloc
        BlocProvider(
          create: (context) => di.sl<TrailsBloc>(),
        ),
        // Badges Bloc
        BlocProvider(
          create: (context) => di.sl<BadgesBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'Bahaa Discover',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
        // TODO: Implement proper routing with GoRouter
      ),
    );
  }
}
