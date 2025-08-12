import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/tarefa.dart';

class TarefaProvider extends ChangeNotifier {
  List<Tarefa> _tarefas = [];
  List<Tarefa> get tarefas => _tarefas;

  TarefaProvider() {
    _carregarTarefas();
  }

  Future<void> _carregarTarefas() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('tarefas');
    if (data != null) {
      final List decoded = jsonDecode(data) as List;
      _tarefas = decoded
          .map((e) => Tarefa.fromJson(e as Map<String, dynamic>))
          .toList();
      notifyListeners();
    }
  }

  Future<void> _salvar() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(_tarefas.map((t) => t.toJson()).toList());
    await prefs.setString('tarefas', encoded);
  }

  Future<void> adicionar(String titulo) async {
    if (titulo.trim().isEmpty) return;
    _tarefas.add(Tarefa(titulo: titulo.trim()));
    await _salvar();
    notifyListeners();
  }

  Future<void> toggleConcluida(int index) async {
    _tarefas[index].concluida = !_tarefas[index].concluida;
    await _salvar();
    notifyListeners();
  }

  Future<void> remover(int index) async {
    _tarefas.removeAt(index);
    await _salvar();
    notifyListeners();
  }
}
