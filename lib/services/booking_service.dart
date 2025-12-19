import '../models/booking.dart';
import '../models/animal.dart';
import '../models/room.dart';

class BookingService {
  BookingService._internal();
  static final BookingService instance = BookingService._internal();
  final List<Booking> _bookings = [];
  int _nextId = 1;
  List<Booking> get bookings => List.unmodifiable(_bookings);
  Booking addBooking({
    required Animal animal,
    required Room room,
    required DateTime checkIn,
    required DateTime checkOut,
    required List<String> services,
    String status = 'En attente',
  }) {
    final booking = Booking(
      id: _nextId++,
      animal: animal,
      room: room,
      checkIn: checkIn,
      checkOut: checkOut,
      services: services,
      status: status,
    );
    _bookings.add(booking);
    return booking;
  }

  Booking? getBookingById(int id) {
    try {
      return _bookings.firstWhere((b) => b.id == id);
    } catch (_) {
      return null;
    }
  }

  Booking? updateBookingStatus(int id, String status) {
    final index = _bookings.indexWhere((b) => b.id == id);
    if (index == -1) {
      return null;
    }
    final old = _bookings[index];
    final updated = Booking(
      id: old.id,
      animal: old.animal,
      room: old.room,
      checkIn: old.checkIn,
      checkOut: old.checkOut,
      services: old.services,
      status: status,
    );
    _bookings[index] = updated;
    return updated;
  }
}
