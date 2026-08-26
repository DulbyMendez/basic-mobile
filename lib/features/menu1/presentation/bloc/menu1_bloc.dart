import 'package:flutter_bloc/flutter_bloc.dart';
import 'menu1_event.dart';
import 'menu1_state.dart';

/// BLoC for menu1 feature
class Menu1Bloc extends Bloc<Menu1Event, Menu1State> {
  Menu1Bloc() : super(const Menu1Initial()) {
    on<LoadMenu1Data>(_onLoadMenu1Data);
  }

  Future<void> _onLoadMenu1Data(
    LoadMenu1Data event,
    Emitter<Menu1State> emit,
  ) async {
    emit(const Menu1Loaded());
  }
}

