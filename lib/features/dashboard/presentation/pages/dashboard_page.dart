
import 'package:flutter/material.dart';
import '../../../pacientes/presentation/pages/pacientes_page.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../citas/presentation/pages/citas_page.dart';

class DashboardPage extends StatelessWidget {
  final Map<String, dynamic> usuario;
  final String token;

  const DashboardPage({
    super.key,
    required this.usuario,
    required this.token,
  });

  @override
  Widget build(BuildContext context) {
    final String nombre =
        usuario['nombre_completo']?.toString() ?? 'Usuario';

    final String rol =
        usuario['rol']?.toString() ?? '';

    final modulos = <Map<String, dynamic>>[];

    if (rol == 'administrador' || rol == 'secretaria') {
      modulos.add({
        'titulo': 'Pacientes',
        'descripcion': 'Consultar y buscar pacientes',
        'icono': Icons.people_outline,
        'color': const Color(0xFF2878C8),
      });
    }

    if (rol == 'administrador' ||
        rol == 'secretaria' ||
        rol == 'audiologo') {
      modulos.add({
        'titulo': 'Citas',
        'descripcion': 'Consultar citas y agenda',
        'icono': Icons.calendar_month_outlined,
        'color': const Color(0xFF159B83),
      });
    }

    if (rol == 'administrador' || rol == 'audiologo') {
      modulos.add({
        'titulo': 'Resultados',
        'descripcion': 'Consultar resultados audiológicos',
        'icono': Icons.assignment_outlined,
        'color': const Color(0xFF8059B7),
      });
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'S.U.D.A',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        foregroundColor: AppColors.primary,
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            onPressed: () {
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/',
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.all(
                    Radius.circular(20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.waving_hand_outlined,
                      color: Colors.white,
                      size: 32,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Bienvenido',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      nombre,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      rol.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              const Text(
                'Panel principal',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF243247),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Selecciona el módulo al que deseas ingresar.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 22),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: modulos.length,
                gridDelegate:
                    const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 280,
                  mainAxisExtent: 170,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  final modulo = modulos[index];

                  return Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
onTap: () {
  if (modulo['titulo'] == 'Pacientes') {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PacientesPage(token: token),
      ),
    );
    return;
  }

  if (modulo['titulo'] == 'Citas') {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CitasPage(token: token),
      ),
    );
    return;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('Módulo ${modulo['titulo']} seleccionado'),
    ),
  );
},
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              modulo['icono'] as IconData,
                              color: modulo['color'] as Color,
                              size: 34,
                            ),
                            const SizedBox(height: 15),
                            Text(
                              modulo['titulo'] as String,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF243247),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              modulo['descripcion'] as String,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
