import 'package:flutter/material.dart';
import 'results_screen.dart';
import 'camera_screen.dart';

class ModelSelectionScreen extends StatefulWidget {
  const ModelSelectionScreen({super.key});

  @override
  State<ModelSelectionScreen> createState() => _ModelSelectionScreenState();
}

class _ModelSelectionScreenState extends State<ModelSelectionScreen> {
  final Map<String, bool> models = {
    'YOLO': false,
    'MobileNet': false,
    'COCO-SSD': false,
    'EfficientDet': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Seleccionar modelos')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Seleccione uno o varios algoritmos para probar:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: models.keys.map((name) {
                  return SwitchListTile(
                    title: Text(name),
                    value: models[name]!,
                    onChanged: (val) {
                      setState(() {
                        models[name] = val;
                      });
                    },
                  );
                }).toList(),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CameraScreen(selectedModels: models),
                  ),
                );
              },
              child: const Text('Continuar con cámara'),
            ),
          ],
        ),
      ),
    );
  }
}
