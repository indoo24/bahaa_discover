import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/badge.dart';
import '../../domain/repositories/badges_repository.dart';

// Events
abstract class BadgesEvent extends Equatable {
  const BadgesEvent();

  @override
  List<Object?> get props => [];
}

class LoadBadges extends BadgesEvent {}

class LoadUserProfile extends BadgesEvent {}

class AddPoints extends BadgesEvent {
  final String action;
  final int points;

  const AddPoints(this.action, this.points);

  @override
  List<Object?> get props => [action, points];
}

class FilterByCategory extends BadgesEvent {
  final String category;

  const FilterByCategory(this.category);

  @override
  List<Object?> get props => [category];
}

// States
abstract class BadgesState extends Equatable {
  const BadgesState();

  @override
  List<Object?> get props => [];
}

class BadgesInitial extends BadgesState {}

class BadgesLoading extends BadgesState {}

class BadgesLoaded extends BadgesState {
  final List<Badge> allBadges;
  final UserProfile userProfile;
  final List<Badge> earnedBadges;
  final List<Badge> lockedBadges;

  const BadgesLoaded({
    required this.allBadges,
    required this.userProfile,
    required this.earnedBadges,
    required this.lockedBadges,
  });

  @override
  List<Object?> get props =>
      [allBadges, userProfile, earnedBadges, lockedBadges];
}

class BadgesError extends BadgesState {
  final String message;

  const BadgesError(this.message);

  @override
  List<Object?> get props => [message];
}

// BLoC
class BadgesBloc extends Bloc<BadgesEvent, BadgesState> {
  final BadgesRepository repository;

  BadgesBloc({required this.repository}) : super(BadgesInitial()) {
    on<LoadBadges>(_onLoadBadges);
    on<LoadUserProfile>(_onLoadUserProfile);
    on<AddPoints>(_onAddPoints);
    on<FilterByCategory>(_onFilterByCategory);
  }

  Future<void> _onLoadBadges(
    LoadBadges event,
    Emitter<BadgesState> emit,
  ) async {
    emit(BadgesLoading());

    final badgesResult = await repository.getAllBadges();
    final profileResult = await repository.getUserProfile();

    await badgesResult.fold(
      (failure) async {
        emit(BadgesError(failure.message));
      },
      (badges) async {
        await profileResult.fold(
          (failure) async {
            emit(BadgesError(failure.message));
          },
          (profile) async {
            final earnedResult =
                await repository.getEarnedBadges(profile.earnedBadges);

            earnedResult.fold(
              (failure) => emit(BadgesError(failure.message)),
              (earned) {
                final locked = badges
                    .where((b) => !profile.earnedBadges.contains(b.id))
                    .toList();

                emit(BadgesLoaded(
                  allBadges: badges,
                  userProfile: profile,
                  earnedBadges: earned,
                  lockedBadges: locked,
                ));
              },
            );
          },
        );
      },
    );
  }

  Future<void> _onLoadUserProfile(
    LoadUserProfile event,
    Emitter<BadgesState> emit,
  ) async {
    final result = await repository.getUserProfile();

    result.fold(
      (failure) => emit(BadgesError(failure.message)),
      (profile) {
        // Reload badges with new profile
        add(LoadBadges());
      },
    );
  }

  Future<void> _onAddPoints(
    AddPoints event,
    Emitter<BadgesState> emit,
  ) async {
    final result = await repository.addPoints(event.action, event.points);

    result.fold(
      (failure) => emit(BadgesError(failure.message)),
      (profile) {
        // Reload badges to check for newly earned badges
        add(LoadBadges());
      },
    );
  }

  Future<void> _onFilterByCategory(
    FilterByCategory event,
    Emitter<BadgesState> emit,
  ) async {
    if (state is BadgesLoaded) {
      final currentState = state as BadgesLoaded;
      final filtered = currentState.allBadges
          .where((badge) => badge.category == event.category)
          .toList();

      final earnedFiltered = filtered
          .where((b) => currentState.userProfile.earnedBadges.contains(b.id))
          .toList();

      final lockedFiltered = filtered
          .where((b) => !currentState.userProfile.earnedBadges.contains(b.id))
          .toList();

      emit(BadgesLoaded(
        allBadges: filtered,
        userProfile: currentState.userProfile,
        earnedBadges: earnedFiltered,
        lockedBadges: lockedFiltered,
      ));
    }
  }
}
