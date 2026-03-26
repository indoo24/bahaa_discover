import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/trail.dart';
import '../repositories/trails_repository.dart';

class GetTrailById implements UseCase<Trail, TrailIdParams> {
  final TrailsRepository repository;

  GetTrailById(this.repository);

  @override
  Future<Either<Failure, Trail>> call(TrailIdParams params) async {
    return await repository.getTrailById(params.id);
  }
}

class TrailIdParams extends Equatable {
  final String id;

  const TrailIdParams({required this.id});

  @override
  List<Object?> get props => [id];
}
