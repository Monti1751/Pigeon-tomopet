import 'package:equatable/equatable.dart';

enum PetStatType { hunger, happiness, energy }

class PetEntity extends Equatable {
  final int id;
  final int hunger;
  final int happiness;
  final int energy;
  final DateTime lastInteraction;
  final String name;
  final int age;

  const PetEntity({
    required this.id,
    required this.hunger,
    required this.happiness,
    required this.energy,
    required this.lastInteraction,
    this.name = 'Pigeon',
    this.age = 0,
  });

  PetEntity copyWith({
    int? hunger,
    int? happiness,
    int? energy,
    DateTime? lastInteraction,
    String? name,
    int? age,
  }) {
    return PetEntity(
      id: id,
      hunger: hunger ?? this.hunger,
      happiness: happiness ?? this.happiness,
      energy: energy ?? this.energy,
      lastInteraction: lastInteraction ?? this.lastInteraction,
      name: name ?? this.name,
      age: age ?? this.age,
    );
  }

  bool get needsAttention {
    return hunger <= 20 || happiness <= 20 || energy <= 20;
  }

  @override
  List<Object?> get props => [id, hunger, happiness, energy, lastInteraction, name, age];
}