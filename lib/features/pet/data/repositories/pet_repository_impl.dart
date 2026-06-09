import 'dart:async';
import 'package:pigeon_tomopet/features/pet/data/datasources/pet_local_data_source.dart';
import 'package:pigeon_tomopet/features/pet/data/models/pet_model.dart';
import 'package:pigeon_tomopet/features/pet/domain/entities/pet_entity.dart';
import 'package:pigeon_tomopet/features/pet/domain/repositories/pet_repository.dart';
import 'package:pigeon_tomopet/core/constants/app_constants.dart';

class PetRepositoryImpl implements PetRepository {
  final PetLocalDataSource localDataSource;
  final StreamController<PetEntity> _petStreamController = StreamController<PetEntity>.broadcast();

  PetRepositoryImpl(this.localDataSource);

  @override
  Future<PetEntity?> getPet() async {
    return await localDataSource.getPet();
  }

  @override
  Future<void> savePet(PetEntity pet) async {
    await localDataSource.savePet(pet as PetModel);
    _petStreamController.add(pet);
  }

  @override
  Future<void> feedPet(int amount) async {
    final pet = await getPet();
    if (pet != null) {
      final newHunger = (pet.hunger + amount).clamp(AppConstants.minStatValue, AppConstants.maxStatValue);
      final updatedPet = pet.copyWith(
        hunger: newHunger,
        lastInteraction: DateTime.now(),
      );
      await savePet(updatedPet);
    }
  }

  @override
  Future<void> playWithPet(int amount) async {
    final pet = await getPet();
    if (pet != null) {
      final newHappiness = (pet.happiness + amount).clamp(AppConstants.minStatValue, AppConstants.maxStatValue);
      final newEnergy = (pet.energy - amount).clamp(AppConstants.minStatValue, AppConstants.maxStatValue);
      final updatedPet = pet.copyWith(
        happiness: newHappiness,
        energy: newEnergy,
        lastInteraction: DateTime.now(),
      );
      await savePet(updatedPet);
    }
  }

  @override
  Future<void> restPet(int amount) async {
    final pet = await getPet();
    if (pet != null) {
      final newEnergy = (pet.energy + amount).clamp(AppConstants.minStatValue, AppConstants.maxStatValue);
      final updatedPet = pet.copyWith(
        energy: newEnergy,
        lastInteraction: DateTime.now(),
      );
      await savePet(updatedPet);
    }
  }

  @override
  Stream<PetEntity> watchPet() {
    return _petStreamController.stream;
  }

  @override
  Future<void> initializePet(String name) async {
    final pet = PetModel(
      id: 1,
      hunger: AppConstants.maxStatValue,
      happiness: AppConstants.maxStatValue,
      energy: AppConstants.maxStatValue,
      lastInteraction: DateTime.now(),
      name: name,
      age: 0,
    );
    await savePet(pet);
  }

  Future<PetEntity?> calculateStatDegradation() async {
    final pet = await getPet();
    if (pet == null) return null;

    final now = DateTime.now();
    final difference = now.difference(pet.lastInteraction).inSeconds;
    final degradationAmount = (difference / 60).floor().clamp(0, 10);

    if (degradationAmount > 0) {
      final updatedPet = pet.copyWith(
        hunger: (pet.hunger - degradationAmount).clamp(AppConstants.minStatValue, AppConstants.maxStatValue),
        happiness: (pet.happiness - degradationAmount).clamp(AppConstants.minStatValue, AppConstants.maxStatValue),
        energy: (pet.energy - degradationAmount).clamp(AppConstants.minStatValue, AppConstants.maxStatValue),
        lastInteraction: now,
      );
      await savePet(updatedPet);
      return updatedPet;
    }
    return pet;
  }

  void dispose() {
    _petStreamController.close();
  }
}