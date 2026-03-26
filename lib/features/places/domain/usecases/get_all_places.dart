import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/place.dart';
import '../repositories/places_repository.dart';

/// Use case for getting all places
class GetAllPlaces implements UseCase<List<Place>, NoParams> {
  final PlacesRepository repository;

  GetAllPlaces(this.repository);

  @override
  Future<Either<Failure, List<Place>>> call(NoParams params) async {
    return await repository.getAllPlaces();
  }
}
