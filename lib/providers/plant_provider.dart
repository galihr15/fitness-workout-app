import 'package:flutter_riverpod/flutter_riverpod.dart';

class Plant {
  final String id;
  final String name;
  final String type;
  final String imageUrl;
  final int waterLevel;
  final int health;
  final DateTime lastWatered;
  final int waterInterval;

  Plant({
    required this.id,
    required this.name,
    required this.type,
    required this.imageUrl,
    required this.waterLevel,
    required this.health,
    required this.lastWatered,
    required this.waterInterval,
  });

  Plant copyWith({
    String? id,
    String? name,
    String? type,
    String? imageUrl,
    int? waterLevel,
    int? health,
    DateTime? lastWatered,
    int? waterInterval,
  }) {
    return Plant(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      imageUrl: imageUrl ?? this.imageUrl,
      waterLevel: waterLevel ?? this.waterLevel,
      health: health ?? this.health,
      lastWatered: lastWatered ?? this.lastWatered,
      waterInterval: waterInterval ?? this.waterInterval,
    );
  }
}

class PlantNotifier extends StateNotifier<List<Plant>> {
  PlantNotifier() : super(_initialPlants);

  static final List<Plant> _initialPlants = [
    Plant(
      id: '1',
      name: 'Monstera',
      type: 'Indoor Plant',
      imageUrl: 'assets/monstera.png',
      waterLevel: 30,
      health: 85,
      lastWatered: DateTime.now().subtract(const Duration(hours: 48)),
      waterInterval: 24,
    ),
    Plant(
      id: '2',
      name: 'Snake Plant',
      type: 'Succulent',
      imageUrl: 'assets/snake_plant.png',
      waterLevel: 60,
      health: 92,
      lastWatered: DateTime.now().subtract(const Duration(hours: 72)),
      waterInterval: 72,
    ),
    Plant(
      id: '3',
      name: 'Peace Lily',
      type: 'Flowering Plant',
      imageUrl: 'assets/peace_lily.png',
      waterLevel: 20,
      health: 78,
      lastWatered: DateTime.now().subtract(const Duration(hours: 24)),
      waterInterval: 48,
    ),
    Plant(
      id: '4',
      name: 'Spider Plant',
      type: 'Hanging Plant',
      imageUrl: 'assets/spider_plant.png',
      waterLevel: 45,
      health: 88,
      lastWatered: DateTime.now().subtract(const Duration(hours: 36)),
      waterInterval: 36,
    ),
  ];

  void waterPlant(String plantId) {
    state = state.map((plant) {
      if (plant.id == plantId) {
        return plant.copyWith(
          waterLevel: 100,
          lastWatered: DateTime.now(),
          health: plant.health < 100 ? plant.health + 5 : 100,
        );
      }
      return plant;
    }).toList();
  }

  void updatePlantHealth() {
    state = state.map((plant) {
      final hoursSinceWatered = DateTime.now().difference(plant.lastWatered).inHours;
      int newWaterLevel = (plant.waterLevel - (hoursSinceWatered / 2)).clamp(0, 100).toInt();
      int newHealth = (plant.health - (hoursSinceWatered / 10)).clamp(0, 100).toInt();
      
      return plant.copyWith(
        waterLevel: newWaterLevel,
        health: newHealth,
      );
    }).toList();
  }
}

final plantsProvider = StateNotifierProvider<PlantNotifier, List<Plant>>((ref) {
  return PlantNotifier();
});