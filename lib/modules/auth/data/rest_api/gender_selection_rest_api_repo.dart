import 'package:fpdart/fpdart.dart';
import 'package:fitness_app/core/failures/repo_failure.dart';
import 'package:fitness_app/modules/app/domain/entitties/base_entity.dart';
import 'package:fitness_app/modules/auth/data/datasource/gender_selection_remote_data_source.dart';
import 'package:fitness_app/modules/auth/domain/entities/gender_selection_entity.dart';
import 'package:fitness_app/modules/auth/domain/params/gender_selection_param.dart';
import 'package:fitness_app/modules/auth/domain/repository/gender_selection_repo.dart';

class GenderSelectionRestApiRepo implements GenderSelectionRepo {
  final GenderSelectionRemoteDataSource dataSource;

  GenderSelectionRestApiRepo(this.dataSource);

  @override
  Future<Either<RepoFailure, BaseEntity<GenderSelectionEntity>>> 
      genderSelection(
    GenderSelectionParam param,
  ) =>
      dataSource.genderSelection(param).then(
        (value) => value.fold(
          (l) => left(RepoFailure(error: l.error)),
          (response) {
            try {
              return right(
                response.toDomain(
                  (val) => val!.toEntity(),
                ),
              );
            } catch (e) {
              return left(RepoFailure(error: e.toString()));
            }
          },
        ),
      );
}

