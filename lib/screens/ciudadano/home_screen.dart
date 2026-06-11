import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool tieneInternet = true;

  @override
  void initState() {
    super.initState();
    verificarConexion();
  }

  Future<void> verificarConexion() async {
    final resultado = await Connectivity().checkConnectivity();

    setState(() {
      tieneInternet = !resultado.contains(
        ConnectivityResult.none,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text(
          "Alerta Albarracina",
        ),
        centerTitle: true,
      ),

      body: RefreshIndicator(
        onRefresh: verificarConexion,

        child: SingleChildScrollView(
          physics:
              const AlwaysScrollableScrollPhysics(),

          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              // BOTÓN PRINCIPAL

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.red.shade700,
                  borderRadius:
                      BorderRadius.circular(20),
                ),

                child: Column(
                  children: [
                    const Icon(
                      Icons.warning_rounded,
                      color: Colors.white,
                      size: 60,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "EMERGENCIA",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      "Reporte una incidencia rápidamente",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            '/reportar',
                          );
                        },

                        icon: const Icon(
                          Icons.add_alert,
                        ),

                        label: const Text(
                          "REPORTAR AHORA",
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ESTADO DE RED

              Card(
                elevation: 2,

                child: ListTile(
                  leading: Icon(
                    tieneInternet
                        ? Icons.cloud_done
                        : Icons.cloud_off,

                    color: tieneInternet
                        ? Colors.green
                        : Colors.red,
                  ),

                  title: const Text(
                    "Estado de la red",
                  ),

                  subtitle: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [
                      Text(
                        tieneInternet
                            ? "Conectado a Internet"
                            : "Modo Emergencia SMS",
                      ),

                      const SizedBox(height: 4),

                      Text(
                        tieneInternet
                            ? "Los reportes serán enviados a la central."
                            : "Los reportes serán preparados como SMS de emergencia.",
                        style:
                            const TextStyle(
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  trailing: IconButton(
                    icon: const Icon(
                      Icons.refresh,
                    ),

                    onPressed:
                        verificarConexion,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // ACCIONES

              GridView.count(
                shrinkWrap: true,

                physics:
                    const NeverScrollableScrollPhysics(),

                crossAxisCount: 2,

                crossAxisSpacing: 15,
                mainAxisSpacing: 15,

                children: [
                  accionCard(
                    context,
                    titulo: "Mis Reportes",
                    icono: Icons.history,
                    ruta: '/mis-reportes',
                  ),

                  accionCard(
                    context,
                    titulo: "Serenazgo Demo",
                    icono: Icons.security,
                    ruta: '/serenazgo',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget accionCard(
    BuildContext context, {
    required String titulo,
    required IconData icono,
    required String ruta,
  }) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          ruta,
        );
      },

      child: Card(
        elevation: 3,

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [
            Icon(
              icono,
              size: 45,
              color: Colors.blue,
            ),

            const SizedBox(height: 10),

            Text(
              titulo,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}