import 'package:flutter/material.dart';

class ResultsScreen extends StatelessWidget {
  final Map<String, bool> selectedModels;
  final String? videoPath;

  const ResultsScreen({super.key, required this.selectedModels, this.videoPath});

  @override
  Widget build(BuildContext context) {
    final activeModels = selectedModels.keys.where((k) => selectedModels[k] == true).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultados'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'Resultados comparativos',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            if (videoPath != null) ...[
              const SizedBox(height: 10),
              Text('Video analizado: $videoPath'),
            ],
            const SizedBox(height: 20),
            ...activeModels.map((m) => Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  elevation: 2,
                  child: ListTile(
                    title: Text(m),
                    subtitle: const Text('Aquí va la precisión,tiempo y fps..'),
                    trailing: const Icon(Icons.bar_chart),
                  ),
                )),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                'Aqui va el grafico',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
