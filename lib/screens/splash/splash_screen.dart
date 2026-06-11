import 'dart:async';
import 'package:flutter/material.dart';
import '../onboarding/registro_inicial_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../ciudadano/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> verificarRegistro() async {

    await Future.delayed(
      const Duration(seconds: 2),
    );

    final prefs =
        await SharedPreferences.getInstance();

    final registrado =
        prefs.getBool('registrado') ?? false;

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => registrado
            ? const HomeScreen()
            : const RegistroInicialScreen(),
      ),
    );
  }
  @override
  void initState() {
    super.initState();

    verificarRegistro();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.shield,
              size: 100,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            const Text(
              "ALERTA ALBARRACINA",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Ciudadanos protegidos",
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
