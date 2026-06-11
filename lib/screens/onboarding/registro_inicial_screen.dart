import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../ciudadano/home_screen.dart';

class RegistroInicialScreen extends StatefulWidget {
  const RegistroInicialScreen({super.key});

  @override
  State<RegistroInicialScreen> createState() =>
      _RegistroInicialScreenState();
}

class _RegistroInicialScreenState
    extends State<RegistroInicialScreen> {
      Future<void> guardarDatos() async {
        final prefs =
            await SharedPreferences.getInstance();
        await prefs.setString(
          'nombre',
          nombreController.text,
        );
        await prefs.setString(
          'dni',
          dniController.text,
        );
        await prefs.setString(
          'celular',
          celularController.text,
        );
        await prefs.setBool(
          'registrado',
          true,
        );
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const HomeScreen(),
          ),
        );
      } 

  final nombreController =
      TextEditingController();

  final dniController =
      TextEditingController();

  final celularController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Registro Inicial",
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            const Icon(
              Icons.person_add,
              size: 80,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            const Text(
              "Complete sus datos una sola vez",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: "Nombre Completo",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: dniController,
              keyboardType:
                  TextInputType.number,
              decoration: const InputDecoration(
                labelText: "DNI",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: celularController,
              keyboardType:
                  TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Celular",
                border: OutlineInputBorder(),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  if (nombreController.text.isEmpty ||
                      dniController.text.isEmpty ||
                      celularController.text.isEmpty) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Complete todos los campos",
                        ),
                      ),
                    );
                    return;
                  }
                  guardarDatos();
                },
                child: const Text(
                  "Continuar",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}