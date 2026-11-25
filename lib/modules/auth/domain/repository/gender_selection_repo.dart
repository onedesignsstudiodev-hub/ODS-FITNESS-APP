import 'package:fpdart/fpdart.dart';
import 'package:fitness_app/core/failures/repo_failure.dart';
import 'package:fitness_app/modules/app/domain/entitties/base_entity.dart';
import 'package:fitness_app/modules/auth/domain/entities/gender_selection_entity.dart';
import 'package:fitness_app/modules/auth/domain/params/gender_selection_param.dart';

abstract class GenderSelectionRepo {
  Future<Either<RepoFailure, BaseEntity<GenderSelectionEntity>>> 
      genderSelection(
    GenderSelectionParam param,
  );
}

