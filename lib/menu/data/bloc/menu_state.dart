abstract class MenuState {}

class MenuLoading extends MenuState {}

class MenuLoaded extends MenuState {
  final List<String> menu;

  MenuLoaded(this.menu);
}

class MenuError extends MenuState {
  final String message;

  MenuError(this.message);
}