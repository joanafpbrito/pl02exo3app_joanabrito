import 'package:flutter/material.dart';
import '../code/storage_service.dart';
import '../code/bmi_record.dart';
import 'person_history_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<String> nomes = [];

  @override
  void initState() {
    super.initState();
    carregarNomes();
  }

  void carregarNomes() async {
    final todos = await StorageService.obterTodos();

    final lista = todos
        .map((e) => e.nome)
        .toSet()
        .toList();

    setState(() {
      nomes = lista;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Histórico")),
      body: ListView.builder(
        itemCount: nomes.length,
        itemBuilder: (context, index) {
          final nome = nomes[index];

          return Card(
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text(nome),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PersonHistoryScreen(nome: nome),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}