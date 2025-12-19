import 'package:flutter/material.dart';
import '../../models/booking.dart';
import '../../services/booking_service.dart';

class BookingDetailsScreen extends StatelessWidget {
  const BookingDetailsScreen({super.key});
  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  String _formatDateRange(DateTime start, DateTime end) {
    return '${_formatDate(start)} - ${_formatDate(end)}';
  }

  @override
  Widget build(BuildContext context) {
    final int bookingId = ModalRoute.of(context)!.settings.arguments as int;
    final List<Booking> all = BookingService.instance.bookings;
    Booking? booking;
    for (final b in all) {
      if (b.id == bookingId) {
        booking = b;
        break;
      }
    }
    if (booking == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Details de la reservation'),
        ),
        body: const Center(
          child: Text('Reservation introuvable.'),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text('Reservation ${booking.id}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              booking.animal.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text('Chambre: ${booking.room.name}'),
            const SizedBox(height: 8),
            Text(
                'Sejour: ${_formatDateRange(booking.checkIn, booking.checkOut)}'),
            const SizedBox(height: 8),
            Text('Statut: ${booking.status}'),
            const SizedBox(height: 16),
            const Text(
              'Services:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            if (booking.services.isEmpty)
              const Text('Aucun service supplementaire.')
            else
              ...booking.services.map((s) => Text('- $s')),
          ],
        ),
      ),
    );
  }
}
