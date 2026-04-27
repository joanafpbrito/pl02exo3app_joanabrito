import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../code/bmi_record.dart';

class StorageService {
  static const String key = "bmi_history";

  static Future<void> salvar(BMIRecord record) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> lista = prefs.getStringList(key) ?? [];

    lista.add(jsonEncode(record.toMap()));

    await prefs.setStringList(key, lista);
  }

  static List<BMIRecord> _decodeList(List<String> lista) {
    return lista.map((e) {
      final map = jsonDecode(e) as Map<String, dynamic>;
      return BMIRecord.fromMap(map);
    }).toList();
  }

  static Future<List<BMIRecord>> obterTodos() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> lista = prefs.getStringList(key) ?? [];

    return _decodeList(lista);
  }

  static Future<List<BMIRecord>> obterPorNome(String nome) async {
    final todos = await StorageService.obterTodos();

    return todos.where((e) => e.nome == nome).toList();
  }

  static Future<void> limparPorNome(String nome) async {
    final todos = await StorageService.obterTodos();

    final filtrados = todos.where((e) => e.nome != nome).toList();

    final prefs = await SharedPreferences.getInstance();

    final encoded = filtrados
        .map((e) => jsonEncode(e.toMap()))
        .toList();

    await prefs.setStringList(key, encoded);
  }

  static Future<void> limparTudo() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}