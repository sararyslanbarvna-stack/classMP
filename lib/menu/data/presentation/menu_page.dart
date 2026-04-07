import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:classworkmp/menu/data/menu_repository.dart';

import '../bloc/menu_bloc.dart';
import '../bloc/menu_event.dart';
import '../bloc/menu_state.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MenuBloc(MenuRepository())..add(LoadMenuEvent()),
      child: Scaffold(
        appBar: AppBar(title: const Text("Menu")),
        body: BlocListener<MenuBloc, MenuState>(
          listener: (context, state) {
            if (state is MenuError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          child: BlocBuilder<MenuBloc, MenuState>(
            builder: (context, state) {
              // 🔄 Loading
              if (state is MenuLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              // ✅ Success
              if (state is MenuLoaded) {
                return ListView.builder(
                  itemCount: state.menu.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(state.menu[index]),
                    );
                  },
                );
              }

              // ❌ Error fallback
              return const Center(child: Text("Something went wrong"));
            },
          ),
        ),
      ),
    );
  }
}