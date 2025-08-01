import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/sesion_clase.dart';
import '../../domain/usecases/crear_sesion_clase.dart';
import '../widgets/qr_generator_widget.dart';

class CrearSesionPage extends StatefulWidget {
  final CrearSesionUseCase useCase;
  final int docenteId;
  final int idGrupo;

  const CrearSesionPage({
    super.key,
    required this.useCase,
    required this.docenteId,
    required this.idGrupo,
  });

  @override
  State<CrearSesionPage> createState() => _CrearSesionPageState();
}

class _CrearSesionPageState extends State<CrearSesionPage> {
  SesionClase? sesion;

  void _crearSesion() async {
    final ahora = DateTime.now();
    final qrToken = const Uuid().v4(); // Token único
    final idSesion = const Uuid().v4(); // UUID para la sesión

    final nuevaSesion = SesionClase(
      idSesion: idSesion,
      idGrupo: widget.idGrupo,
      fechaHora: ahora,
      qrToken: qrToken,
      creadoPor: widget.docenteId,
    );

    await widget.useCase(nuevaSesion);
    setState(() {
      sesion = nuevaSesion;
    });
  }

  @override
  void initState() {
    super.initState();
    _crearSesion();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva Sesión')),
      body: Center(
        child: sesion == null
            ? const CircularProgressIndicator()
            : QrGeneratorWidget(
          qrToken: sesion!.qrToken,
          fechaHora: sesion!.fechaHora,
        ),
      ),
    );
  }
}
