
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/services/citas_service.dart';

class CitasPage extends StatefulWidget {
  final String token;

  const CitasPage({
    super.key,
    required this.token,
  });

  @override
  State<CitasPage> createState() => _CitasPageState();
}

class _CitasPageState extends State<CitasPage> {
  final TextEditingController _buscarController = TextEditingController();

  List<Map<String, dynamic>> _citas = [];

  bool _cargando = true;
  String? _error;
  String _estado = '';
  DateTime? _fecha;

  @override
  void initState() {
    super.initState();
    _cargarCitas();
  }

  @override
  void dispose() {
    _buscarController.dispose();
    super.dispose();
  }

  String _fechaParaApi(DateTime fecha) {
    final mes = fecha.month.toString().padLeft(2, '0');
    final dia = fecha.day.toString().padLeft(2, '0');

    return '${fecha.year}-$mes-$dia';
  }

  Future<void> _cargarCitas() async {
    setState(() {
      _cargando = true;
      _error = null;
    });

    try {
      final resultado = await CitasService.obtenerCitas(
        token: widget.token,
        buscar: _buscarController.text,
        fecha: _fecha == null ? '' : _fechaParaApi(_fecha!),
        estado: _estado,
      );

      if (!mounted) return;

      setState(() {
        _citas = resultado;
        _cargando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _cargando = false;
      });
    }
  }

  Future<void> _seleccionarFecha() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: _fecha ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      helpText: 'Seleccionar fecha de citas',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
    );

    if (fecha != null) {
      setState(() => _fecha = fecha);
      _cargarCitas();
    }
  }

  String _mostrarFecha(dynamic valor) {
    if (valor == null) return 'Sin fecha';

    final fecha = DateTime.tryParse(valor.toString());
    if (fecha == null) return valor.toString();

    return '${fecha.day.toString().padLeft(2, '0')}/'
        '${fecha.month.toString().padLeft(2, '0')}/'
        '${fecha.year}';
  }

  String _mostrarHora(dynamic valor) {
    if (valor == null) return 'Sin hora';

    final texto = valor.toString();

    // Si la hora viene como ISO, por ejemplo 1970-01-01T08:30:00.000Z.
    final fecha = DateTime.tryParse(texto);
    if (fecha != null && texto.contains('T')) {
      return '${fecha.hour.toString().padLeft(2, '0')}:'
          '${fecha.minute.toString().padLeft(2, '0')}';
    }

    // Si viene como 08:30:00.
    if (texto.length >= 5 && texto.contains(':')) {
      return texto.substring(0, 5);
    }

    return texto;
  }

  String _nombreEstado(dynamic valor) {
    if (valor == null || valor.toString().isEmpty) {
      return 'Sin estado';
    }

    return valor.toString().replaceAll('_', ' ');
  }

  Widget _filtros() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _buscarController,
              onSubmitted: (_) => _cargarCitas(),
              decoration: InputDecoration(
                hintText: 'Buscar paciente o documento',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  tooltip: 'Buscar',
                  onPressed: _cargarCitas,
                  icon: const Icon(Icons.arrow_forward),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _seleccionarFecha,
                    icon: const Icon(Icons.calendar_today, size: 18),
                    label: Text(
                      _fecha == null
                          ? 'Todas las fechas'
                          : _mostrarFecha(_fechaParaApi(_fecha!)),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: 'Quitar fecha',
                  onPressed: _fecha == null
                      ? null
                      : () {
                          setState(() => _fecha = null);
                          _cargarCitas();
                        },
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _estado,
              decoration: InputDecoration(
                labelText: 'Estado de la cita',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: '',
                  child: Text('Todos los estados'),
                ),
                DropdownMenuItem(
                  value: 'pendiente',
                  child: Text('Pendiente'),
                ),
                DropdownMenuItem(
                  value: 'confirmada',
                  child: Text('Confirmada'),
                ),
                DropdownMenuItem(
                  value: 'atendida',
                  child: Text('Atendida'),
                ),
                DropdownMenuItem(
                  value: 'cancelada',
                  child: Text('Cancelada'),
                ),
              ],
              onChanged: (valor) {
                setState(() => _estado = valor ?? '');
                _cargarCitas();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _tarjetaCita(Map<String, dynamic> cita) {
    final paciente = cita['pacientes'] as Map<String, dynamic>?;
    final tipo = cita['tipos_atencion'] as Map<String, dynamic>?;

    final nombre = paciente?['nombre']?.toString() ?? 'Paciente no asignado';
    final documento = paciente?['documento']?.toString() ?? 'Sin documento';
    final telefono = paciente?['telefono']?.toString() ?? '';
    final tipoAtencion = tipo?['nombre']?.toString() ?? 'Sin tipo de atención';
    final estado = _nombreEstado(cita['estado']);

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.primary.withValues(alpha: 0.10),
                  child: Icon(
                    Icons.calendar_month,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        nombre,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Documento: $documento',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    estado,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _dato(Icons.calendar_today, _mostrarFecha(cita['fecha_cita'])),
            const SizedBox(height: 8),
            _dato(Icons.access_time, _mostrarHora(cita['hora_cita'])),
            const SizedBox(height: 8),
            _dato(Icons.medical_services_outlined, tipoAtencion),
            if (telefono.isNotEmpty) ...[
              const SizedBox(height: 8),
              _dato(Icons.phone, telefono),
            ],
          ],
        ),
      ),
    );
  }

  Widget _dato(IconData icono, String texto) {
    return Row(
      children: [
        Icon(icono, size: 17, color: Colors.grey.shade600),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            texto,
            style: TextStyle(color: Colors.grey.shade700),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Citas'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primary,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'Actualizar',
            onPressed: _cargarCitas,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _filtros(),
              const SizedBox(height: 16),
              Expanded(
                child: _cargando
                    ? const Center(child: CircularProgressIndicator())
                    : _error != null
                        ? Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: Colors.red,
                                  size: 42,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  _error!,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 12),
                                ElevatedButton.icon(
                                  onPressed: _cargarCitas,
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('Reintentar'),
                                ),
                              ],
                            ),
                          )
                        : _citas.isEmpty
                            ? const Center(
                                child: Text('No se encontraron citas'),
                              )
                            : Column(
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 10,
                                      ),
                                      child: Text(
                                        '${_citas.length} citas encontradas',
                                        style: TextStyle(
                                          color: Colors.grey.shade700,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: ListView.builder(
                                      itemCount: _citas.length,
                                      itemBuilder: (context, index) {
                                        return _tarjetaCita(_citas[index]);
                                      },
                                    ),
                                  ),
                                ],
                              ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
