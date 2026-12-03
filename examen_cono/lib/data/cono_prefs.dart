import 'package:shared_preferences/shared_preferences.dart';

import '../domain/cono.dart';

class ConoPrefs {
  Future<void> guardar(Cono t) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('radio', t.radio);
    await prefs.setDouble('altura', t.altura);
  }

  Future<Cono?> leer() async {
    final prefs = await SharedPreferences.getInstance();
    final radio = prefs.getDouble('radio');
    final altura = prefs.getDouble('altura');
    if (radio == null || altura == null) return null;
    return Cono(radio, altura);
  }
}
