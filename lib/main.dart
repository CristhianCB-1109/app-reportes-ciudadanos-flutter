import 'package:flutter/material.dart';

import 'screens/splash/splash_screen.dart';
import 'screens/ciudadano/home_screen.dart';
import 'screens/ciudadano/reportar_screen.dart';
import 'screens/ciudadano/mis_reportes_screen.dart';
import 'screens/serenazgo/serenazgo_screen.dart';

void main() {
  runApp(const AlertaAlbarracinaApp());
}

class AlertaAlbarracinaApp extends StatelessWidget {
  const AlertaAlbarracinaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Alerta Albarracina',

      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),

      initialRoute: '/',

      routes: {
        '/': (context) => const SplashScreen(),

        '/home': (context) => const HomeScreen(),

        '/reportar': (context) => const ReportarScreen(),

        '/mis-reportes': (context) => const MisReportesScreen(),

        '/serenazgo': (context) => const SerenazgoScreen(),
      },
    );
  }
}