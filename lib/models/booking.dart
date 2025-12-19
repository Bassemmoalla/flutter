import 'animal.dart';
import 'room.dart';

class Booking {
  final int id;
  final Animal animal;
  final Room room;
  final DateTime checkIn;
  final DateTime checkOut;
  final List<String> services;
  final String status;
  Booking({
    required this.id,
    required this.animal,
    required this.room,
    required this.checkIn,
    required this.checkOut,
    required this.services,
    required this.status,
  });
}
