import 'package:calculadora_resistencia/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:calculadora_resistencia/features/resistencia/presentation/cubit/resistor_cubit.dart';
import 'package:calculadora_resistencia/features/resistencia/presentation/pages/resistencia_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Resistencia',
      theme: appTheme,
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => ResistorCubit(),
        child: const ResistenciaPage(),
      ),
    );
  }
}