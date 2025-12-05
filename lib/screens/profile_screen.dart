import 'package:flutter/material.dart';
import '../app_state.dart';
import '../app_state_provider.dart';
import '../locator.dart';
import '../services/plant_service.dart';
import '../models/plant_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameController;
  late PlantService _plantService;
  late AppState _appState;

  @override
  void initState() {
    super.initState();
    print('ProfileScreen: initState вызван');
    _plantService = locator<PlantService>();
    _plantService.addListener(_onPlantsChanged);
    _nameController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print('ProfileScreen: didChangeDependencies вызван');

    _appState = AppStateProvider.of(context);

    _nameController.text = _appState.user.name;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _plantService.removeListener(_onPlantsChanged);
    super.dispose();
  }

  void _onPlantsChanged() {
    setState(() {});
  }

  void _saveProfile() {
    final newName = _nameController.text.trim();
    if (newName.isNotEmpty) {
      AppStateProvider.updateUserName(context, newName);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Имя сохранено!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Получаем актуальное состояние для отображения
    final appState = AppStateProvider.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Профиль'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Редактирование имени
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Редактирование профиля',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Имя пользователя',
                          border: OutlineInputBorder(),
                          hintText: 'Введите ваше имя',
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _saveProfile,
                          child: const Text('Сохранить имя'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Список растений
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Мои растения',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),

                      _plantService.plants.isEmpty
                          ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Text(
                            'Пока нет растений',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      )
                          : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _plantService.plants.length,
                        itemBuilder: (context, index) {
                          final plant = _plantService.plants[index];
                          return _PlantViewItem(plant: plant);
                        },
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

class _PlantViewItem extends StatelessWidget {
  final PlantModel plant;

  const _PlantViewItem({required this.plant});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: const Icon(Icons.eco, color: Colors.green),
        title: Text(
          plant.name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          'Добавлено: ${plant.formattedDate}',
          style: const TextStyle(fontSize: 14),
        ),
      ),
    );
  }
}