import 'package:flutter/material.dart';
import '../code/storage_service.dart';
import '../code/bmi_record.dart';

class PersonHistoryScreen extends StatefulWidget {
  final String nome;

  const PersonHistoryScreen({super.key, required this.nome});

  @override
  State<PersonHistoryScreen> createState() => _PersonHistoryScreenState();
}

class _PersonHistoryScreenState extends State<PersonHistoryScreen> {
  List<BMIRecord> historico = [];

  @override
  void initState() {
    super.initState();
    carregar();
  }

  void carregar() async {
    final todos = await StorageService.obterTodos();

    setState(() {
      historico = todos.where((e) => e.nome == widget.nome).toList();
    });
  }

  void limpar() async {
    await StorageService.limparPorNome(widget.nome);
    carregar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.nome)),
      body: Column(
        children: [
          TextButton(
            onPressed: limpar,
            child: const Text("Limpar histórico desta pessoa"),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: historico.length,
              itemBuilder: (context, index) {
                final item = historico[index];

                return Card(
                  child: ListTile(
                    title: Text("IMC: ${item.imc.toStringAsFixed(2)}"),
                    subtitle: Text(item.classificacao),
                    trailing: Text(item.data),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}