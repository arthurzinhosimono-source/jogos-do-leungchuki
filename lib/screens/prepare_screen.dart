import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'tada_screen.dart';

class PrepareScreen extends StatefulWidget {
  const PrepareScreen({super.key});

  @override
  State<PrepareScreen> createState() => _PrepareScreenState();
}

class _PrepareScreenState extends State<PrepareScreen> {
  final FlutterTts tts = FlutterTts();

  final List<Map<String, String>> ingredients = [
    {
      'name': 'Frango',
      'image': 'chicken.png',
    },
    {
      'name': 'Farinha de trigo',
      'image': 'flour.png',
    },
    {
      'name': 'Ovo',
      'image': 'egg.png',
    },
    {
      'name': 'Leite',
      'image': 'milk.png',
    },
    {
      'name': 'Sal',
      'image': 'salt.png',
    },
    {
      'name': 'Pimenta',
      'image': 'pepper.png',
    },
    {
      'name': 'Farinha de rosca',
      'image': 'breadcrumbs.png',
    },
  ];

  final Set<String> selected = {};

  @override
  void initState() {
    super.initState();
    tts.setLanguage('pt-BR');
    tts.speak(
      'Vamos escolher os ingredientes para nossa receita!',
    );
  }

  void selectIngredient(String name) {
    setState(() {
      if (selected.contains(name)) {
        selected.remove(name);
      } else {
        selected.add(name);
      }
    });
  }

  Future<void> finishPreparation() async {
    await tts.stop();

    await tts.speak(
      'Muito bem! Todos os ingredientes foram selecionados!',
    );

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TadaScreen(),
      ),
    );
  }

  @override
  void dispose() {
    tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escolha os ingredientes'),
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(15),
            child: Text(
              'Toque nos ingredientes para adicioná-los à receita!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: ingredients.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final item = ingredients[index];
                final name = item['name']!;
                final isSelected = selected.contains(name);

                return GestureDetector(
                  onTap: () => selectIngredient(name),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.green.shade100
                          : Colors.orange.shade50,
                      border: Border.all(
                        color: isSelected
                            ? Colors.green
                            : Colors.orange,
                        width: 3,
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Image.asset(
                              'assets/ingredients/${item['image']}',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Text(
                          name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Icon(
                          isSelected
                              ? Icons.check_circle
                              : Icons.add_circle_outline,
                          color: isSelected
                              ? Colors.green
                              : Colors.orange,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  '${selected.length} de ${ingredients.length} ingredientes',
                  style: const TextStyle(fontSize: 17),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed:
                      selected.length == ingredients.length
                          ? finishPreparation
                          : null,
                  child: const Text(
                    'PREPARAR',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Esta é uma simulação de culinária. O preparo '
                  'real e o uso de óleo quente devem ser feitos '
                  'somente por um adulto.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
