import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/place.dart';
import '../repositories/places_repository.dart';

/// Use case for getting a place by ID
class GetPlaceById implements UseCase<Place, String> {
  final PlacesRepository repository;

  GetPlaceById(this.repository);

  @override
  Future<Either<Failure, Place>> call(String id) async {
    return await repository.getPlaceById(id);
  }
}
