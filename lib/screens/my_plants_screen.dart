import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../plants_provider.dart';
import '../models/plant_model.dart';

class MyPlantsScreen extends ConsumerWidget {
  const MyPlantsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TextEditingController plantNameController = TextEditingController();
    final plantsState = ref.watch(plantsProvider);
    final plants = plantsState.plants;
    final plantChangeCount = plantsState.plantChangeCount;

    void _addPlant() {
      final plantName = plantNameController.text.trim();
      if (plantName.isNotEmpty) {
        ref.read(plantsProvider.notifier).addPlant(plantName);
        plantNameController.clear();
        FocusScope.of(context).unfocus();
      }
    }

    void _removePlant(String id) {
      ref.read(plantsProvider.notifier).removePlant(id);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои растения'),
        actions: [
          // Счетчик изменений в AppBar
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Tooltip(
              message: 'Количество изменений списка',
              child: Row(
                children: [
                  const Icon(Icons.refresh, size: 18, color: Colors.orange),
                  const SizedBox(width: 4),
                  Text('$plantChangeCount'),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.add_circle, color: Colors.green),
                      const SizedBox(width: 8),
                      Text(
                        'Добавить растение (всего: ${plants.length})',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: plantNameController,
                          decoration: const InputDecoration(
                            labelText: 'Название растения',
                            border: OutlineInputBorder(),
                            hintText: 'Введите название',
                            prefixIcon: Icon(Icons.eco),
                          ),
                          onSubmitted: (_) => _addPlant(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: _addPlant,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(60, 60),
                          backgroundColor: Colors.green,
                        ),
                        child: const Icon(Icons.add, size: 28),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Изменений списка: $plantChangeCount',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Список растений
          Expanded(
            child: plants.isEmpty
                ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.eco, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Пока нет растений',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Добавьте первое растение',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            )
                : Column(
              children: [
                // Статистика
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  color: Colors.green.withOpacity(0.05),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.eco, color: Colors.green, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        'Растений: ${plants.length}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.refresh, color: Colors.orange, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        'Изменений: $plantChangeCount',
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: plants.length,
                    itemBuilder: (context, index) {
                      final plant = plants[index];
                      return _PlantItem(
                        plant: plant,
                        onDelete: () => _removePlant(plant.id),
                      );
                    },
                  ),
                ),
              ],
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