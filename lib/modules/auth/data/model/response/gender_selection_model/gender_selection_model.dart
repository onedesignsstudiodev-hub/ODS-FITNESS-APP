import 'package:fitness_app/modules/auth/domain/entities/gender_selection_entity.dart';

class GenderSelectionModel {
  String? userMessage;
  bool? status;

  GenderSelectionModel({
    this.userMessage,
    this.status,
  });

  factory GenderSelectionModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      GenderSelectionModel(
        userMessage: json['userMessage'] as String?,
        status: json['status'] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'userMessage': userMessage,
        'status': status,
      };

  GenderSelectionEntity toEntity() {
    return GenderSelectionEntity(
      userMessage: userMessage ?? '',
      status: status ?? false,
    );
  }
}

