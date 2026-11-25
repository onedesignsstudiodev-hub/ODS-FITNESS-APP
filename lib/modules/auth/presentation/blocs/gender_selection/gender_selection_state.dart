part of 'gender_selection_bloc.dart';

class GenderSelectionState extends Equatable {
  final GenderSelectionViewInitialParams initialParams;
  final ApiResponse<BaseEntity<GenderSelectionEntity>> genderSelectionResponse;

  const GenderSelectionState({
    required this.initialParams,
    this.genderSelectionResponse = const ApiResponse.init(),
  });

   GenderSelectionState copyWith({
    GenderSelectionViewInitialParams? initialParams,
    ApiResponse<BaseEntity<GenderSelectionEntity>>? genderSelectionResponse,
  }) {
    GenderSelectionState data =   GenderSelectionState(
      initialParams: initialParams ?? this.initialParams,
      genderSelectionResponse: genderSelectionResponse ?? this.genderSelectionResponse,
    );
    Utils.logInfo(data.toString(), name: "GenderSelection");
    return data;
  }

 @override
  List<Object?> get props => [initialParams, genderSelectionResponse];

  @override
  String toString() {
    return 'GenderSelectionState(initialParams: $initialParams, genderSelectionResponse: ${genderSelectionResponse.toString()})';
  }
}

