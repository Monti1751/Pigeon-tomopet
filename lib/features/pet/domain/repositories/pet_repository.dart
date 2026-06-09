import 'package:pigeon_tomopet/features/pet/domain/entities/pet_entity.dart';

abstract class PetRepository {
  Future<PetEntity?> getPet();

  Future<void> savePet(PetEntity pet);

  Future<void> feedPet(int amount);

  Future<void> playWithPet(int amount);

  Future<void> restPet(int amount);

  Stream<PetEntity> watchPet();

  Future<void> initializePet(String name);
}