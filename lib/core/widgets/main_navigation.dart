import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:basic_mobile/core/navigation/app_router.dart';

/// Main navigation widget with bottom navigation bar
class MainNavigation extends StatefulWidget {
  final Widget child;

  const MainNavigation({
    super.key,
    required this.child,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        context.go(AppRouter.home);
        break;
      case 1:
        context.go(AppRouter.menu1);
        break;
      case 2:
        context.go(AppRouter.menu2);
        break;
      case 3:
        context.go(AppRouter.menu3);
        break;
      case 4:
        context.go(AppRouter.profile);
        break;
    }
  }

  int _getCurrentIndex(String location) {
    switch (location) {
      case AppRouter.home:
        return 0;
      case AppRouter.menu1:
        return 1;
      case AppRouter.menu2:
        return 2;
      case AppRouter.menu3:
        return 3;
      case AppRouter.profile:
        return 4;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final index = _getCurrentIndex(location);
    
    if (_currentIndex != index) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          _currentIndex = index;
        });
      });
    }

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'Menú Uno',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'Menú Dos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'Menú Tres',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

