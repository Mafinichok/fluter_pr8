import 'package:flutter/material.dart';
import '../locator.dart';
import '../services/plant_service.dart';
import '../models/plant_model.dart';

class MyPlantsScreen extends StatefulWidget {
  const MyPlantsScreen({super.key});

  @override
  State<MyPlantsScreen> createState() => _MyPlantsScreenState();
}

class _MyPlantsScreenState extends State<MyPlantsScreen> {
  final TextEditingController _plantNameController = TextEditingController();
  late PlantService _plantService;

  @override
  void initState() {
    super.initState();
    _plantService = locator<PlantService>();
    _plantService.addListener(_onPlantsChanged);
  }

  @override
  void dispose() {
    _plantNameController.dispose();
    _plantService.removeListener(_onPlantsChanged);
    super.dispose();
  }

  void _onPlantsChanged() {
    setState(() {});
  }

  void _addPlant() {
    final plantName = _plantNameController.text.trim();
    if (plantName.isNotEmpty) {
      _plantService.addPlant(plantName);
      _plantNameController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  void _removePlant(String id) {
    _plantService.removePlant(id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои растения'),
      ),
      body: Column(
        children: [
          // Поле для добавления растения
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _plantNameController,
                    decoration: const InputDecoration(
                      labelText: 'Название растения',
                      border: OutlineInputBorder(),
                      hintText: 'Введите название',
                    ),
                    onSubmitted: (_) => _addPlant(),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _addPlant,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(60, 60),
                  ),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          Expanded(
            child: _plantService.plants.isEmpty
                ? const Center(
              child: Text(
                'Пока нет растений',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: _plantService.plants.length,
              itemBuilder: (context, index) {
                final plant = _plantService.plants[index];
                return _PlantItem(
                  plant: plant,
                  onDelete: () => _removePlant(plant.id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PlantItem extends StatelessWidget {
  final PlantModel plant;
  final VoidCallback onDelete;

  const _PlantItem({
    required this.plant,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: const Icon(Icons.eco, color: Colors.green),
        title: Text(
          plant.name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          'Добавлено: ${plant.formattedDate}',
          style: const TextStyle(fontSize: 14),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
          tooltip: 'Удалить',
        ),
      ),
    );
  }
}