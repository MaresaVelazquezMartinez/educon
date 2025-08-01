import 'dart:math';
import 'package:flutter/material.dart';
import 'package:educontrol/features/sesionclase/presentation/widgets/qr_generator_widget.dart';
import 'package:educontrol/core/database/appBD.dart';

void generarSesion(BuildContext context, int idGrupo, int idDocente) async {
  final now = DateTime.now();
  final qrToken = _generarTokenAleatorio();

  try {
    final response = await appBD.client
        .from('sesionclase')
        .insert({
      'id_grupo': idGrupo,
      'fecha_hora': now.toIso8601String(),
      'qr_token': qrToken,
      'creada_por': idDocente,
    })
        .select()
        .single();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QrGeneratorWidget(
          qrToken: qrToken,
          fechaHora: now,
        ),
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error al generar sesión: $e')),
    );
  }
}

String _generarTokenAleatorio({int longitud = 12}) {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  final rand = Random();
  return List.generate(longitud, (_) => chars[rand.nextInt(chars.length)]).join();
}
