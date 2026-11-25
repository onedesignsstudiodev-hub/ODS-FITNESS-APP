import 'package:fitness_app/modules/auth/data/model/request/gender_selection_request_model/gender_selection_request_model.dart';

class GenderSelectionParam {
  final String token;
  final String email;

  const GenderSelectionParam({
    required this.token,
    required this.email,
  });

  GenderSelectionRequestModel toModel() => GenderSelectionRequestModel(
        token: token,
        email: email,
      );
}
