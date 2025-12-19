import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../models/animal.dart';
import '../../services/animal_service.dart';
import '../../widgets/primary_button.dart';

class AnimalProfileScreen extends StatefulWidget {
  const AnimalProfileScreen({super.key});
  @override
  State<AnimalProfileScreen> createState() => _AnimalProfileScreenState();
}

class _AnimalProfileScreenState extends State<AnimalProfileScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _speciesController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _sizeController = TextEditingController();
  final TextEditingController _healthController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  String? _photoPath;
  bool _isSaving = false;
  @override
  void initState() {
    super.initState();
    final Animal? existing = AnimalService.instance.currentAnimal;
    if (existing != null) {
      _nameController.text = existing.name;
      _speciesController.text = existing.species;
      _ageController.text = existing.age.toString();
      _sizeController.text = existing.size;
      _healthController.text = existing.healthInfo;
      _notesController.text = existing.notes;
      _photoPath = existing.photoPath;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _speciesController.dispose();
    _ageController.dispose();
    _sizeController.dispose();
    _healthController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      maxHeight: 800,
    );
    if (image != null) {
      setState(() {
        _photoPath = image.path;
      });
    }
  }

  void _save() {
    final form = _formKey.currentState;
    if (form == null) return;
    if (!form.validate()) return;
    setState(() {
      _isSaving = true;
    });
    final int age = int.tryParse(_ageController.text.trim()) ?? 0;
    final animal = Animal(
      name: _nameController.text.trim(),
      species: _speciesController.text.trim(),
      age: age,
      size: _sizeController.text.trim(),
      healthInfo: _healthController.text.trim(),
      notes: _notesController.text.trim(),
      photoPath: _photoPath,
    );
    AnimalService.instance.saveAnimal(animal);
    setState(() {
      _isSaving = false;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final bool hasPhoto = _photoPath != null && _photoPath!.isNotEmpty;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil de mon animal'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: _pickImage,
                        child: CircleAvatar(
                          radius: 48,
                          backgroundImage:
                              hasPhoto ? FileImage(File(_photoPath!)) : null,
                          child: hasPhoto
                              ? null
                              : const Icon(
                                  Icons.add_a_photo,
                                  size: 32,
                                ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text('Touchez pour choisir une photo'),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Nom',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Veuillez saisir le nom';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _speciesController,
                        decoration: const InputDecoration(
                          labelText: 'Espece',
                          hintText: 'Chien, chat, lapin...',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Veuillez saisir l\'espece';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _ageController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Age (en annees)',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Veuillez saisir l\'age';
                          }
                          final int? age = int.tryParse(value.trim());
                          if (age == null || age < 0) {
                            return 'Age invalide';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _sizeController,
                        decoration: const InputDecoration(
                          labelText: 'Taille',
                          hintText: 'Petit, Moyen, Grand...',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Veuillez saisir la taille';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _healthController,
                        decoration: const InputDecoration(
                          labelText: 'Infos sante (allergies, traitement...)',
                        ),
                        maxLines: 2,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _notesController,
                        decoration: const InputDecoration(
                          labelText: 'Notes diverses',
                        ),
                        maxLines: 3,
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(
                        label: _isSaving
                            ? 'Enregistrement...'
                            : 'Enregistrer le profil',
                        onPressed: _isSaving ? null : _save,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
