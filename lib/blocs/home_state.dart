abstract class HomeState {}

class InitState extends HomeState {
  InitState();
}

class LoadingState extends HomeState {
  LoadingState();
}

class UpdateUIState extends HomeState {
  UpdateUIState();
}

class ShowConfirmationPopUpState extends HomeState {
  int index;
  ShowConfirmationPopUpState(this.index);
}
