import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyectoai/Gastos/bloc/gastos_bloc.dart';
import 'package:proyectoai/chatbot.dart';
import 'package:proyectoai/pages/home_page.dart';
import 'package:proyectoai/pages/login_page.dart';
import 'package:proyectoai/pages/main_tabs_page.dart';
import 'package:proyectoai/pages/nuevo_gasto_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:proyectoai/proyeccion_gastos.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => GastosBloc()..add(CargarGastosEvent()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTextTheme = GoogleFonts.poppinsTextTheme();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (_) => const LoginPage(),
        '/home': (_) => const HomePage(),
        '/nuevo': (_) => const NuevoGastoPage(),
        '/main_tabs': (_) => const MainTabsPage(),
        '/chatbot': (_) => const Chatbot(),
        '/proyeccion': (_) => const ProyeccionGastosScreen(),
      },

      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF7F9FC),
        textTheme: baseTextTheme,
        fontFamily: GoogleFonts.poppins().fontFamily,

        primaryColor: Color(0xFF00C896),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF00C896),
          primary: Color(0xFF00C896),
          secondary: Color(0xFF2F80ED),
          error: Color(0xFFEB5757),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF00C896),
          foregroundColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF00C896),
            foregroundColor: Colors.white,
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: Color(0xFFEB5757),
          contentTextStyle: TextStyle(color: Colors.white),
        ),
        inputDecorationTheme: InputDecorationTheme(
          labelStyle: TextStyle(color: Color(0xFF2D3436)),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF00C896)),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF2F80ED)),
          ),
        ),
      ),
    );
  }
}
