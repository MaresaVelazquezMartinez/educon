import 'dart:async';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrGeneratorWidget extends StatefulWidget {
  final String qrToken;
  final DateTime fechaHora; // timestamp de la sesión

  const QrGeneratorWidget({
    super.key,
    required this.qrToken,
    required this.fechaHora,
  });

  @override
  State<QrGeneratorWidget> createState() => _QrGeneratorWidgetState();
}

class _QrGeneratorWidgetState extends State<QrGeneratorWidget> {
  late Timer _timer;
  Duration tiempoRestante = Duration.zero;

  @override
  void initState() {
    super.initState();
    _calcularTiempoRestante();
    _timer = Timer.periodic(Duration(seconds: 1), (_) => _actualizarTiempo());
  }

  void _calcularTiempoRestante() {
    final expiracion = widget.fechaHora.add(Duration(minutes: 10));
    final ahora = DateTime.now();
    setState(() {
      tiempoRestante = expiracion.difference(ahora);
      if (tiempoRestante.isNegative) {
        tiempoRestante = Duration.zero;
      }
    });
  }

  void _actualizarTiempo() {
    _calcularTiempoRestante();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minutos = tiempoRestante.inMinutes.remainder(60).toString().padLeft(2, '0');
    final segundos = tiempoRestante.inSeconds.remainder(60).toString().padLeft(2, '0');

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        QrImageView(
          data: widget.qrToken,
          version: QrVersions.auto,
          size: 250.0,
          gapless: false,
          backgroundColor: Colors.white,
        ),
        SizedBox(height: 20),
        Text(
          tiempoRestante == Duration.zero
              ? 'Código expirado'
              : 'Expira en: $minutos:$segundos',
          style: TextStyle(
            fontSize: 18,
            color: tiempoRestante == Duration.zero ? Colors.red : Colors.black,
          ),
        ),
      ],
    );
  }
}
