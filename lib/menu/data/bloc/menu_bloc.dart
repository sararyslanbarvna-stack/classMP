import 'package:classworkmp/menu/data/menu_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'menu_event.dart';
import 'menu_state.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final MenuRepository repository;

  MenuBloc(this.repository) : super(MenuLoading()) {
    on<LoadMenuEvent>((event, emit) async {
      emit(MenuLoading());
      try {
        final menu = await repository.fetchMenu();
        emit(MenuLoaded(menu));
      } catch (e) {
        emit(MenuError(e.toString()));
      }
    });
  }
}