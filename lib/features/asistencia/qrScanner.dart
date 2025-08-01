import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:educontrol/core/database/appBD.dart';

class QRScannerScreen extends StatelessWidget {
  final int idAlumno;
  const QRScannerScreen({super.key, required this.idAlumno});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escanear QR')),
      body: MobileScanner(
        onDetect: (capture) async {
          final List<Barcode> barcodes = capture.barcodes;
          if (barcodes.isNotEmpty) {
            final String? qrToken = barcodes.first.rawValue;
            if (qrToken != null) {
              try {
                final now = DateTime.now();

                final response = await appBD.client
                    .from('sesionclase')
                    .select()
                    .eq('qr_token', qrToken)
                    .single();

                final fechaSesion = DateTime.parse(response['fecha_hora']);
                final diferencia = now.difference(fechaSesion);

                if (diferencia.inMinutes <= 10) {
                  final idSesion = response['id_sesion'];

                  await appBD.client.from('asistencia').insert({
                    'id_alumno': idAlumno,
                    'id_sesion': idSesion,
                    'estado': 1,
                    'fecha_hora': now.toIso8601String(),
                  });

                  Navigator.pop(context); // Cerrar scanner
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("✅ Asistencia registrada")),
                  );
                } else {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("⏱️ Código expirado")),
                  );
                }
              } catch (e) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("❌ Error: $e")),
                );
              }
            }
          }
        },
      ),
    );
  }
}
