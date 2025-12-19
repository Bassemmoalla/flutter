import 'package:flutter/material.dart';
import '../models/booking.dart';

class BookingCard extends StatelessWidget {
  final Booking booking;
  final Widget? trailing;
  final VoidCallback? onTap;
  const BookingCard({
    super.key,
    required this.booking,
    this.trailing,
    this.onTap,
  });
  String _formatDateRange(DateTime start, DateTime end) {
    final startStr =
        '${start.day.toString().padLeft(2, '0')}/${start.month.toString().padLeft(2, '0')}/${start.year}';
    final endStr =
        '${end.day.toString().padLeft(2, '0')}/${end.month.toString().padLeft(2, '0')}/${end.year}';
    return '$startStr - $endStr';
  }

  Color _statusColor(String status) {
    if (status == 'En attente') {
      return Colors.orange;
    }
    if (status == 'En cours') {
      return Colors.blue;
    }
    if (status == 'Terminee') {
      return Colors.green;
    }
    if (status == 'Annulee') {
      return Colors.red;
    }
    return Colors.grey;
  }

  IconData _statusIcon(String status) {
    if (status == 'En attente') {
      return Icons.hourglass_empty;
    }
    if (status == 'En cours') {
      return Icons.pets;
    }
    if (status == 'Terminee') {
      return Icons.check_circle;
    }
    if (status == 'Annulee') {
      return Icons.cancel;
    }
    return Icons.help_outline;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _statusColor(booking.status),
          child: Icon(
            _statusIcon(booking.status),
            color: Colors.white,
          ),
        ),
        title: Text('Res ${booking.id} • ${booking.animal.name}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(booking.room.name),
            Text(_formatDateRange(booking.checkIn, booking.checkOut)),
          ],
        ),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}
