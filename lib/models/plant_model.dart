import 'package:intl/intl.dart';

class PlantModel {
  final String id;
  final String name;
  final DateTime createdAt;

  PlantModel({
    required this.id,
    required this.name,
    required this.createdAt,
  });

  PlantModel.create({required this.name})
      : id = DateTime.now().millisecondsSinceEpoch.toString(),
        createdAt = DateTime.now();

  String get formattedDate {
    return DateFormat('dd.MM.yyyy HH:mm').format(createdAt);
  }

  PlantModel copyWith({
    String? id,
    String? name,
    DateTime? createdAt,
  }) {
    return PlantModel(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}