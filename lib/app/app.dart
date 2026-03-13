import 'package:flutter/material.dart';
import 'package:taxi_service/app/presentation/main_shell.dart';
import 'package:taxi_service/core/theme/app_theme.dart';

class TaxiServiceApp extends StatelessWidget {
  const TaxiServiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GOCAP',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: const MainShell(),
    );
  }
}
