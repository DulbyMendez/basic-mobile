import 'package:flutter_bloc/flutter_bloc.dart';
import 'menu2_event.dart';
import 'menu2_state.dart';

/// BLoC for menu2 feature
class Menu2Bloc extends Bloc<Menu2Event, Menu2State> {
  Menu2Bloc() : super(const Menu2Initial()) {
    on<LoadMenu2Data>(_onLoadMenu2Data);
  }

  Future<void> _onLoadMenu2Data(
    LoadMenu2Data event,
    Emitter<Menu2State> emit,
  ) async {
    emit(const Menu2Loaded());
  }
}

