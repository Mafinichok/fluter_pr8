import 'package:flutter/material.dart';
import '../models/plant_model.dart';

class PlantService extends ChangeNotifier {
  final List<PlantModel> _plants = [];

  List<PlantModel> get plants => List.unmodifiable(_plants);

  void addPlant(String name) {
    if (name.trim().isEmpty) return;

    final plant = PlantModel.create(name: name.trim());
    _plants.insert(0, plant); // Добавляем в начало списка
    notifyListeners();
  }

  void removePlant(String id) {
    _plants.removeWhere((plant) => plant.id == id);
    notifyListeners();
  }

  void clearAllPlants() {
    _plants.clear();
    notifyListeners();
  }
}