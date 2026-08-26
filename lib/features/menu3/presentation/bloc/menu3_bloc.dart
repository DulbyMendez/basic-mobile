import 'package:flutter_bloc/flutter_bloc.dart';
import 'menu3_event.dart';
import 'menu3_state.dart';

/// BLoC for menu3 feature
class Menu3Bloc extends Bloc<Menu3Event, Menu3State> {
  Menu3Bloc() : super(const Menu3Initial()) {
    on<LoadMenu3Data>(_onLoadMenu3Data);
  }

  Future<void> _onLoadMenu3Data(
    LoadMenu3Data event,
    Emitter<Menu3State> emit,
  ) async {
    emit(const Menu3Loaded());
  }
}

