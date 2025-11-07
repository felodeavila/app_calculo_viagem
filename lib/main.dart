import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Viagem',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _distanciaController = TextEditingController();
  final _precoController = TextEditingController();
  final _consumoController = TextEditingController();
  final _velocidadeController = TextEditingController();

  String _resultadoCusto = '-';
  String _resultadoTempo = '-';

  void _mostrarErro(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  void _calcularCusto() {
    final double? distancia = double.tryParse(_distanciaController.text);
    final double? preco = double.tryParse(_precoController.text);
    final double? consumo = double.tryParse(_consumoController.text);

    if (distancia == null || preco == null || consumo == null) {
      _mostrarErro('Para calcular o custo, preencha distância, preço e consumo.');
      return;
    }

    if (distancia <= 0 || preco <= 0 || consumo <= 0) {
      _mostrarErro('Distância, preço e consumo devem ser maiores que zero.');
      return;
    }

    final double custo = (distancia / consumo) * preco;
    setState(() {
      _resultadoCusto = 'R\$ ${custo.toStringAsFixed(2)}';
    });
  }

  void _calcularTempo() {
    final double? distancia = double.tryParse(_distanciaController.text);
    final double? velocidade = double.tryParse(_velocidadeController.text);

    if (distancia == null || velocidade == null) {
      _mostrarErro('Para calcular o tempo, preencha distância e velocidade.');
      return;
    }

    if (distancia <= 0 || velocidade <= 0) {
      _mostrarErro('Distância e velocidade média devem ser maiores que zero.');
      return;
    }

    final double tempo = distancia / velocidade;
    setState(() {
      _resultadoTempo = '${tempo.toStringAsFixed(2)} horas';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cálculo de Viagem'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Dados da Viagem',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _distanciaController,
                        decoration: const InputDecoration(
                          labelText: 'Distância (km)',
                          filled: true,
                        ),
                        keyboardType:
                            const TextInputType.numberWithOptions(decimal: true),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _precoController,
                        decoration: const InputDecoration(
                          labelText: 'Preço Combustível (R\$/L)',
                          filled: true,
                        ),
                        keyboardType:
                            const TextInputType.numberWithOptions(decimal: true),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _consumoController,
                        decoration: const InputDecoration(
                          labelText: 'Consumo (km/L)',
                          filled: true,
                        ),
                        keyboardType:
                            const TextInputType.numberWithOptions(decimal: true),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _velocidadeController,
                        decoration: const InputDecoration(
                          labelText: 'Velocidade Média (km/h)',
                          filled: true,
                        ),
                        keyboardType:
                            const TextInputType.numberWithOptions(decimal: true),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.local_gas_station),
                      label: const Text('Calcular Custo'),
                      onPressed: _calcularCusto,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.av_timer),
                      label: const Text('Calcular Tempo'),
                      onPressed: _calcularTempo,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        'Resultados Estimados',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Custo: $_resultadoCusto',
                        style: const TextStyle(
                            fontSize: 20, color: Colors.teal),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tempo: $_resultadoTempo',
                        style: const TextStyle(
                            fontSize: 20, color: Colors.blueGrey),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

