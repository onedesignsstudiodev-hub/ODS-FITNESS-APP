
import 'package:fitness_app/modules/auth/domain/params/gender_selection_param.dart';

class GenderSelectionRequestModel extends GenderSelectionParam {
  const GenderSelectionRequestModel({
    required super.token,
    required super.email,
  });

  Map<String, dynamic> toJson() => {
        'token': token,
        'email': email,
      };
}
