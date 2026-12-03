import 'dart:math';

import 'package:flutter/material.dart';

import '../../domain/cono.dart';

class ConoPainter extends CustomPainter {
  final Cono cono;

  ConoPainter(this.cono);

  @override
  void paint(Canvas canvas, Size size) {
    // Se escala para que quepa sin perder la proporcion
    final escala = min(
      size.width / (2 * cono.radio),
      size.height / (cono.altura),
    );
    final ancho = (2 * cono.radio) * escala;
    final alto = (cono.altura) * escala;
    final x = (size.width - ancho) / 2;
    final y = (size.height - alto) / 2;

    final tapa = alto * 0.2;
    final base = Rect.fromLTWH(x, y + alto - tapa, ancho, tapa);
    final figura = Path()
      ..moveTo(x, y + alto - tapa / 2)
      ..lineTo(x + ancho / 2, y)
      ..lineTo(x + ancho, y + alto - tapa / 2)
      ..addOval(base);

    canvas.drawPath(figura, Paint()..color = Colors.blue.shade100);
    canvas.drawPath(
      figura,
      Paint()
        ..color = Colors.cyan
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(ConoPainter old) =>
      old.cono.radio != cono.radio || old.cono.altura != cono.altura;
}
