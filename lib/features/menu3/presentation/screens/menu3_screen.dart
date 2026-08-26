import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:basic_mobile/core/styles/app_colors.dart';
import 'package:basic_mobile/features/menu3/presentation/bloc/menu3_bloc.dart';
import 'package:basic_mobile/features/menu3/presentation/bloc/menu3_event.dart';

/// Menu3 screen
class Menu3Screen extends StatelessWidget {
  const Menu3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Menu3Bloc()..add(const LoadMenu3Data()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Menú Tres'),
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
                'Menú Tres',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Contenido del menú tres',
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

