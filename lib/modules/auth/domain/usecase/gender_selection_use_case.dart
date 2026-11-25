import 'package:fpdart/fpdart.dart';
import 'package:fitness_app/modules/app/domain/entitties/base_entity.dart';
import 'package:fitness_app/modules/auth/domain/entities/gender_selection_entity.dart';
import 'package:fitness_app/modules/auth/domain/failures/gender_selection_failure.dart';
import 'package:fitness_app/modules/auth/domain/params/gender_selection_param.dart';
import 'package:fitness_app/modules/auth/domain/repository/gender_selection_repo.dart';

class GenderSelectionUseCase {
  final GenderSelectionRepo repo;

  GenderSelectionUseCase(this.repo);

  Future<
      Either<
          GenderSelectionFailure,
          BaseEntity<GenderSelectionEntity>>> execute(
    GenderSelectionParam data,
  ) async {
    return await repo.genderSelection(data).then(
          (value) => value.fold(
            (err) => left(
              GenderSelectionFailure(error: err.error),
            ),
            (response) => right(response),
          ),
        );
  }
}

