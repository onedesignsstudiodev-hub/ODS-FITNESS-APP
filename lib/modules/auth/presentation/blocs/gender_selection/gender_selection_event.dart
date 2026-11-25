part of 'gender_selection_bloc.dart';

sealed class GenderSelectionEvent {}

class  LoadGenderSelectionEvent extends GenderSelectionEvent {
  final GenderSelectionParam param;
   LoadGenderSelectionEvent(this.param);
}

