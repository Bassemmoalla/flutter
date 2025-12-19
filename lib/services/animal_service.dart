import '../models/animal.dart';

class AnimalService {
  AnimalService._internal();

  static final AnimalService instance = AnimalService._internal();

  Animal? _currentAnimal;

  Animal? get currentAnimal => _currentAnimal;

  void saveAnimal(Animal animal) {
    _currentAnimal = animal;
  }
}
