import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/place.dart';
import '../repositories/places_repository.dart';

/// Use case for searching places
class SearchPlaces implements UseCase<List<Place>, String> {
  final PlacesRepository repository;

  SearchPlaces(this.repository);

  @override
  Future<Either<Failure, List<Place>>> call(String query) async {
    return await repository.searchPlaces(query);
  }
}
