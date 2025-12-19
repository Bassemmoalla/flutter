import 'dart:io';

import 'package:flutter/material.dart';
import '../models/animal.dart';

class AnimalCard extends StatelessWidget {
  final Animal? animal;

  const AnimalCard({
    super.key,
    this.animal,
  });

  @override
  Widget build(BuildContext context) {
    if (animal == null) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Text(
            'Aucun profil animal enregistre pour le moment.',
            style: TextStyle(
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      );
    }

    final bool hasPhoto =
        animal!.photoPath != null && animal!.photoPath!.isNotEmpty;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage:
                      hasPhoto ? FileImage(File(animal!.photoPath!)) : null,
                  child: hasPhoto
                      ? null
                      : const Icon(
                          Icons.pets,
                          size: 28,
                        ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        animal!.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${animal!.species}, ${animal!.age} ans, taille ${animal!.size}',
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (animal!.healthInfo.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text('Sante: ${animal!.healthInfo}'),
            ],
            if (animal!.notes.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text('Notes: ${animal!.notes}'),
            ],
          ],
        ),
      ),
    );
  }
}
