import 'package:fpdart/fpdart.dart';
import 'package:fitness_app/core/failures/repo_failure.dart';
import 'package:fitness_app/modules/app/data/models/base_json.dart';
import 'package:fitness_app/modules/auth/data/model/response/gender_selection_model/gender_selection_model.dart';
import 'package:fitness_app/modules/auth/domain/params/gender_selection_param.dart';
abstract class GenderSelectionRemoteDataSource {
    Future<Either<RepoFailure, BaseJson<GenderSelectionModel>>> genderSelection(GenderSelectionParam data);

}


