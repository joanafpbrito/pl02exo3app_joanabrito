import 'package:flutter/material.dart';
import '../widgets/input_fields.dart';
import '../code/bmi_calculator.dart';
import '../code/storage_service.dart';
import '../code/bmi_record.dart';
import '../screens/history_screen.dart';

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}



class _BMIScreenState extends State<BMIScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _pesoController = TextEditingController();
  final TextEditingController _alturaController = TextEditingController();

  String _resultado = '';
  String _classificacao = '';
  Color _corResultado = Colors.black;

  List<BMIRecord> historico = [];

  @override
  void initState() {
    super.initState();
    carregarHistorico();
  }

  void limparCampos() {
    _nomeController.clear();
    _pesoController.clear();
    _alturaController.clear();

    setState(() {
      _resultado = '';
      _classificacao = '';
      _corResultado = Colors.black;
    }
  );
}

  void carregarHistorico() async {
    final dados = await StorageService.obterTodos();

    debugPrint("Dados recebidos: $dados");

    setState(() {
      historico = dados.reversed.toList();
    });
  }

  void limparHistorico() async {
    if (_nomeController.text.isNotEmpty) {
      await StorageService.limparPorNome(_nomeController.text);
    }
  }

  void _calcular() async {
    if (_formKey.currentState!.validate()) {
      final nome = _nomeController.text;
      final peso = double.parse(_pesoController.text);
      final altura = double.parse(_alturaController.text);
      final imc = calcularIMC(peso, altura);
      final resultado = obterResultadoIMC(imc);
      final now = DateTime.now();

      final dataFormatada =
        "${now.day.toString().padLeft(2, '0')}/"
        "${now.month.toString().padLeft(2, '0')}/"
        "${now.year} "
        "${now.hour.toString().padLeft(2, '0')}:"
        "${now.minute.toString().padLeft(2, '0')}";

      final record = BMIRecord(
        nome: nome,
        imc: imc,
        classificacao: resultado.classificacao,
        data: dataFormatada,
      );

      await StorageService.salvar(record);
      debugPrint("A guardar: ${record.nome} - ${record.imc}");

      final teste = await StorageService.obterTodos();
      debugPrint("TESTE STORAGE: $teste");

      setState(() {
        _resultado = imc.toStringAsFixed(2);
        _classificacao = resultado.classificacao;
        _corResultado = resultado.cor;
      });

      carregarHistorico();
    }
  }

  String? _validar(String? value) {
    if (value == null || value.isEmpty) {
      return 'Campo obrigatório';
    }

    final n = double.tryParse(value);
    if (n == null) return 'Número inválido';
    if (n <= 0) return 'Maior que 0';

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              InputField(
                controller: _nomeController,
                label: 'Nome',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Campo obrigatório';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              InputField(
                controller: _pesoController,
                label: 'Peso (kg)',
                validator: _validar,
              ),
              const SizedBox(height: 16),
              InputField(
                controller: _alturaController,
                label: 'Altura (m ou cm)',
                validator: _validar,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child:
                    ElevatedButton(
                      onPressed: _calcular,
                      child: const Text('Calcular'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child:
                    ElevatedButton(
                      onPressed: limparCampos,
                      child: const Text('Novo Cálculo'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (_resultado.isNotEmpty) ...[
                Text(
                  'IMC: $_resultado',
                  style: TextStyle(fontSize: 22, color: _corResultado),
                ),
                Text(
                  'Classificação: $_classificacao',
                  style: TextStyle(color: _corResultado),
                ),
              ],

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HistoryScreen(),
                    ),
                  );
                },
                child: const Text("Ver Histórico"),
              ),
              /*Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Histórico'),
                  TextButton(
                    onPressed: limparHistorico,
                    child: const Text('Limpar'),
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: historico.length,
                  itemBuilder: (context, index) {
                    final item = historico[index];

                    return Card(
                      elevation: 3,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(
                          item.nome,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          "IMC: ${item.imc.toStringAsFixed(2)} • ${item.classificacao}",
                        ),
                        trailing: Text(item.data),
                      ),
                    );
                  },
                ),
              ),*/
            ],
          ),
        ),
      )
    );
  }
}
