import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/trail.dart';
import '../repositories/trails_repository.dart';

class GetAllTrails implements UseCase<List<Trail>, NoParams> {
  final TrailsRepository repository;

  GetAllTrails(this.repository);

  @override
  Future<Either<Failure, List<Trail>>> call(NoParams params) async {
    return await repository.getAllTrails();
  }
}
