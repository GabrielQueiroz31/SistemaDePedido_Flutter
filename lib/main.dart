import 'package:flutter/material.dart';

import 'views/home_view.dart';

final ValueNotifier<bool> temaEscuro = ValueNotifier(false);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color corPrincipal = Color(0xFF1565C0);
  static const Color corFundo = Color(0xFFF4F6F8);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: temaEscuro,
      builder: (context, darkMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Sistema de Pedidos',

          themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,

          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: corFundo,

            colorScheme: ColorScheme.fromSeed(
              seedColor: corPrincipal,
              primary: corPrincipal,
            ),

            appBarTheme: const AppBarTheme(
              centerTitle: true,
              backgroundColor: corPrincipal,
              foregroundColor: Colors.white,
            ),
          ),

          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,

            colorScheme: ColorScheme.fromSeed(
              seedColor: corPrincipal,
              brightness: Brightness.dark,
            ),

            scaffoldBackgroundColor: const Color(0xFF0F172A),

            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF1E293B),
              foregroundColor: Colors.white,
              centerTitle: true,
            ),

            cardTheme: CardThemeData(
              color: Color(0xFF1E293B),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),

            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                minimumSize: const Size(double.infinity, 60),
              ),
            ),
          ),

          home: const HomeView(),
        );
      },
    );
  }
}