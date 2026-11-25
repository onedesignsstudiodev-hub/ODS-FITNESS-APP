import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fitness_app/core/network/api_response.dart';
import 'package:fitness_app/core/utils/utils.dart';
import 'package:fitness_app/modules/app/domain/entitties/base_entity.dart';
import 'package:fitness_app/modules/auth/domain/entities/gender_selection_entity.dart';
import 'package:fitness_app/modules/auth/domain/params/gender_selection_param.dart';
import 'package:fitness_app/modules/auth/domain/usecase/gender_selection_use_case.dart';
import 'package:fitness_app/modules/auth/presentation/routes/gender_selection_view_initial_params.dart';

part 'gender_selection_event.dart';
part 'gender_selection_state.dart';

class GenderSelectionBloc extends Bloc<GenderSelectionEvent, GenderSelectionState> {
  final GenderSelectionViewInitialParams initialParams;
  final GenderSelectionUseCase _useCase;

  GenderSelectionBloc(this.initialParams, this._useCase)
      : super(GenderSelectionState(initialParams: initialParams)) {
    on<LoadGenderSelectionEvent>(_loadGenderSelectionAction);
  }

  Future<void> _loadGenderSelectionAction(
      LoadGenderSelectionEvent event, Emitter<GenderSelectionState> emit) async {
    emit(state.copyWith(genderSelectionResponse: ApiResponse.loading()));
    
    await _useCase.execute(event.param).then((value) => value.fold(
      (l) {
        emit(state.copyWith(genderSelectionResponse: ApiResponse.error(l.error)));
      }, 
      (r) {
        emit(state.copyWith(genderSelectionResponse: ApiResponse.completed(r)));
      },
    ));
  }
}
