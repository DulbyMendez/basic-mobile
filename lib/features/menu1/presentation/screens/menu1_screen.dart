import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:basic_mobile/core/styles/app_colors.dart';
import 'package:basic_mobile/features/menu1/presentation/bloc/menu1_bloc.dart';
import 'package:basic_mobile/features/menu1/presentation/bloc/menu1_event.dart';

/// Menu1 screen
class Menu1Screen extends StatelessWidget {
  const Menu1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Menu1Bloc()..add(const LoadMenu1Data()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Menú Uno'),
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
                'Menú Uno',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Contenido del menú uno',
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

