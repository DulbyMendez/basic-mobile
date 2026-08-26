import 'package:equatable/equatable.dart';

/// Base class for menu2 states
abstract class Menu2State extends Equatable {
  const Menu2State();

  @override
  List<Object?> get props => [];
}

/// Initial state
class Menu2Initial extends Menu2State {
  const Menu2Initial();
}

/// Loaded state
class Menu2Loaded extends Menu2State {
  const Menu2Loaded();
}

