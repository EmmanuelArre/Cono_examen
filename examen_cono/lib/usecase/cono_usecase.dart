import '../data/cono_prefs.dart';
import '../domain/cono.dart';

class ConoUseCase {
  final ConoPrefs prefs = ConoPrefs();

  // Regresa null si el texto no es un numero mayor que cero
  Cono? crear(String radio, String altura) {
    final v0 = leerNumero(radio);
    final v1 = leerNumero(altura);
    if (v0 == null || v1 == null) return null;
    return Cono(v0, v1);
  }

  double? leerNumero(String texto) {
    final n = double.tryParse(texto.trim().replaceAll(',', '.'));
    if (n == null || !n.isFinite || n <= 0) return null;
    return n;
  }

  Future<void> guardar(Cono t) => prefs.guardar(t);

  Future<Cono?> recuperar() => prefs.leer();
}
