import 'dart:math';

class Cono {
  final double radio;
  final double altura;
  Cono(this.radio, this.altura);

  double volumen() => pi * radio * radio * altura / 3;

  @override
  String toString() => 'Cono(radio: $radio, altura: $altura)';
}
