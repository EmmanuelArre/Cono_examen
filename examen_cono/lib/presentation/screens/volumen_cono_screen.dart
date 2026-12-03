import 'package:flutter/material.dart';

import '../../domain/cono.dart';
import '../../usecase/cono_usecase.dart';
import '../widgets/cono_painter.dart';

class VolumenConoScreen extends StatefulWidget {
  const VolumenConoScreen({super.key});

  @override
  State<VolumenConoScreen> createState() => _VolumenConoScreenState();
}

class _VolumenConoScreenState extends State<VolumenConoScreen> {
  final useCase = ConoUseCase();
  final radioController = TextEditingController();
  final alturaController = TextEditingController();
  Cono? cono;
  String resultado = '';

  @override
  void initState() {
    super.initState();
    cargar();
  }

  // Pone en las cajas los ultimos datos guardados
  Future<void> cargar() async {
    final t = await useCase.recuperar();
    if (t == null || !mounted) return;
    radioController.text = '${t.radio}';
    alturaController.text = '${t.altura}';
  }

  Future<void> calcular() async {
    final t = useCase.crear(radioController.text, alturaController.text);
    setState(() {
      cono = t;
      if (t == null) {
        resultado = 'Escribe numeros mayores que cero';
      } else {
        resultado = 'Volumen: ${t.volumen().toStringAsFixed(2)}';
      }
    });
    if (t != null) await useCase.guardar(t);
  }

  @override
  void dispose() {
    radioController.dispose();
    alturaController.dispose();
    super.dispose();
  }

  Widget caja(String texto, TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: texto,
        border: const OutlineInputBorder(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cono')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            caja('Radio', radioController),
            const SizedBox(height: 12),
            caja('Altura', alturaController),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: calcular,
              child: const Text('Calcular Volumen'),
            ),
            const SizedBox(height: 20),
            Text(resultado, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            if (cono != null)
              CustomPaint(
                size: const Size(250, 200),
                painter: ConoPainter(cono!),
              ),
          ],
        ),
      ),
    );
  }
}
