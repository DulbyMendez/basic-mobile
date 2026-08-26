import 'package:equatable/equatable.dart';

/// Base class for menu2 events
abstract class Menu2Event extends Equatable {
  const Menu2Event();

  @override
  List<Object?> get props => [];
}

/// Event to load menu2 data
class LoadMenu2Data extends Menu2Event {
  const LoadMenu2Data();
}

