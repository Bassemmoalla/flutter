class Animal {
  final String name;
  final String species;
  final int age;
  final String size;
  final String healthInfo;
  final String notes;
  final String? photoPath;

  Animal({
    required this.name,
    required this.species,
    required this.age,
    required this.size,
    this.healthInfo = '',
    this.notes = '',
    this.photoPath,
  });
}
