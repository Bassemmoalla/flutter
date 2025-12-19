import 'package:flutter/material.dart';
import '../../services/booking_service.dart';
import '../../models/booking.dart';
import '../../utils/app_routes.dart';
import '../../widgets/booking_card.dart';

class BookingListScreen extends StatelessWidget {
  const BookingListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final List<Booking> bookings = BookingService.instance.bookings;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes reservations'),
      ),
      body: bookings.isEmpty
          ? const Center(
              child: Text(
                'Aucune reservation pour le moment.',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            )
          : ListView.builder(
              itemCount: bookings.length,
              itemBuilder: (context, index) {
                final booking = bookings[index];
                return BookingCard(
                  booking: booking,
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.bookingDetails,
                      arguments: booking.id,
                    );
                  },
                );
              },
            ),
    );
  }
}
