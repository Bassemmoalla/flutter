import '../models/animal.dart';
import '../models/room.dart';

class RoomSuggestionService {
  RoomSuggestionService._internal();
  static final RoomSuggestionService instance =
      RoomSuggestionService._internal();
  Room suggestRoom(Animal animal) {
    final species = animal.species.toLowerCase();
    final size = animal.size.toLowerCase();
    final age = animal.age;
    if (species.contains('chien')) {
      if (size.contains('grand')) {
        return Room(
          name: 'Suite Grand Chien',
          description:
              'Grand espace avec cour exterieure pour chien de grande taille.',
        );
      }
      if (size.contains('moyen')) {
        return Room(
          name: 'Chambre Chien Confort',
          description: 'Espace confortable pour chien de taille moyenne.',
        );
      }
      return Room(
        name: 'Chambre Petit Chien',
        description: 'Chambre adaptee aux petits chiens.',
      );
    }
    if (species.contains('chat')) {
      return Room(
        name: 'Chambre Chat Confort',
        description: 'Chambre calme avec espace vertical pour chats.',
      );
    }
    if (age < 2) {
      return Room(
        name: 'Suite Junior',
        description: 'Espace adapte aux jeunes animaux actifs.',
      );
    }
    return Room(
      name: 'Chambre Standard',
      description: 'Chambre standard adaptee a la plupart des animaux.',
    );
  }
}
