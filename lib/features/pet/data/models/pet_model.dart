import 'package:pigeon_tomopet/features/pet/domain/entities/pet_entity.dart';

class PetModel extends PetEntity {
  const PetModel({
    required super.id,
    required super.hunger,
    required super.happiness,
    required super.energy,
    required super.lastInteraction,
    super.name = 'Pigeon',
    super.age = 0,
  });

  factory PetModel.fromJson(Map<String, dynamic> json) {
    return PetModel(
      id: json['id'] as int,
      hunger: json['hunger'] as int,
      happiness: json['happiness'] as int,
      energy: json['energy'] as int,
      lastInteraction: DateTime.parse(json['last_interaction'] as String),
      name: json['name'] as String? ?? 'Pigeon',
      age: json['age'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'hunger': hunger,
      'happiness': happiness,
      'energy': energy,
      'last_interaction': lastInteraction.toIso8601String(),
      'name': name,
      'age': age,
    };
  }

  PetModel copyWithModel({
    int? hunger,
    int? happiness,
    int? energy,
    DateTime? lastInteraction,
    String? name,
    int? age,
  }) {
    return PetModel(
      id: id,
      hunger: hunger ?? this.hunger,
      happiness: happiness ?? this.happiness,
      energy: energy ?? this.energy,
      lastInteraction: lastInteraction ?? this.lastInteraction,
      name: name ?? this.name,
      age: age ?? this.age,
    );
  }
}