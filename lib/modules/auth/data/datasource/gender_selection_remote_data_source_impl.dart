import 'package:fpdart/fpdart.dart';
import 'package:fitness_app/core/network/network_service.dart';

import 'package:fitness_app/core/constant/app_url.dart';
import 'package:fitness_app/core/failures/repo_failure.dart';
import 'package:fitness_app/core/network/api_header.dart';
import 'package:fitness_app/modules/app/data/models/base_json.dart';
import 'package:fitness_app/modules/auth/data/datasource/gender_selection_remote_data_source.dart';
import 'package:fitness_app/modules/auth/data/model/response/gender_selection_model/gender_selection_model.dart';
import 'package:fitness_app/modules/auth/domain/params/gender_selection_param.dart';

class GenderSelectionRemoteDataSourceImpl
    implements GenderSelectionRemoteDataSource {
  final NetworkService network;
  final AppUrl appUrl;

  GenderSelectionRemoteDataSourceImpl(
    this.network,
    this.appUrl,
  );

  @override
  Future<Either<RepoFailure, BaseJson<GenderSelectionModel>>> 
      genderSelection(GenderSelectionParam data) =>
      network
          .get(
            AppUrl.genderSelectionUrl,
            ApiHeader.bearerHeaderOnly(data.token),
            query: data.toModel().toJson(),
        // authType: AuthType.cookie,
          )
          .then(
            (value) => value.fold(
              (l) => left(RepoFailure(error: l.error)),
              (response) {
                try {
                  return right(
                    BaseJson<GenderSelectionModel>.fromJson(
                      response.data,
                          GenderSelectionModel.fromJson,
                    ),
                  );
                } catch (e) {
                  return left(RepoFailure(error: e.toString()));
                }
              },
            ),
          );
}

