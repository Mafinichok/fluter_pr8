import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/plant_model.dart';

class PlantsState {
  final List<PlantModel> plants;
  final int plantChangeCount;
  const PlantsState({
    required this.plants,
    required this.plantChangeCount,
  });
  PlantsState copyWith({
    List<PlantModel>? plants,
    int? plantChangeCount,
  }) {
    return PlantsState(
      plants: plants ?? this.plants,
      plantChangeCount: plantChangeCount ?? this.plantChangeCount,
    );
  }
}
class PlantsNotifier extends StateNotifier<PlantsState> {
  PlantsNotifier() : super(
      const PlantsState(
        plants: [],
        plantChangeCount: 0,
      )
  );

  void addPlant(String name) {
    if (name.trim().isEmpty) return;

    final plant = PlantModel.create(name: name.trim());
    final newPlants = [plant, ...state.plants];

    state = state.copyWith(
      plants: newPlants,
      plantChangeCount: state.plantChangeCount + 1,
    );
  }

  void removePlant(String id) {
    final newPlants = state.plants.where((plant) => plant.id != id).toList();

    state = state.copyWith(
      plants: newPlants,
      plantChangeCount: state.plantChangeCount + 1,
    );
  }

  void clearAllPlants() {
    state = state.copyWith(
      plants: [],
      plantChangeCount: state.plantChangeCount + 1,
    );
  }
}
final plantsProvider = StateNotifierProvider<PlantsNotifier, PlantsState>(
      (ref) => PlantsNotifier(),
);

final plantsListProvider = Provider<List<PlantModel>>((ref) {
  return ref.watch(plantsProvider.select((state) => state.plants));
});

final plantChangeCountProvider = Provider<int>((ref) {
  return ref.watch(plantsProvider.select((state) => state.plantChangeCount));
});