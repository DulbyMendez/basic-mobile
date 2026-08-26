import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:basic_mobile/core/styles/app_colors.dart';
import 'package:basic_mobile/features/menu2/presentation/bloc/menu2_bloc.dart';
import 'package:basic_mobile/features/menu2/presentation/bloc/menu2_event.dart';

/// Menu2 screen
class Menu2Screen extends StatelessWidget {
  const Menu2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Menu2Bloc()..add(const LoadMenu2Data()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Menú Dos'),
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.menu,
                size: 64,
                color: AppColors.primary,
              ),
              SizedBox(height: 16),
              Text(
                'Menú Dos',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Contenido del menú dos',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

