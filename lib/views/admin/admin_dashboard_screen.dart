import 'package:flutter/material.dart';
import '../../services/booking_service.dart';
import '../../models/booking.dart';
import '../../utils/app_routes.dart';
import '../../widgets/booking_card.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final List<String> _filterOptions = [
    'Tous',
    'En attente',
    'En cours',
    'Terminee',
    'Annulee',
  ];

  final List<String> _statusOptions = [
    'En attente',
    'En cours',
    'Terminee',
    'Annulee',
  ];

  String _selectedFilter = 'Tous';

  int _countByStatus(List<Booking> bookings, String status) {
    return bookings.where((b) => b.status == status).length;
  }

  List<Booking> _applyFilter(List<Booking> bookings) {
    if (_selectedFilter == 'Tous') {
      return bookings;
    }
    return bookings.where((b) => b.status == _selectedFilter).toList();
  }

  void _onStatusChanged(Booking booking, String newStatus) {
    BookingService.instance.updateBookingStatus(booking.id, newStatus);
    setState(() {});
  }

  void _openDetails(Booking booking) {
    Navigator.pushNamed(
      context,
      AppRoutes.bookingDetails,
      arguments: booking.id,
    );
  }

  Widget _buildBody(
    List<Booking> allBookings,
    int pendingCount,
    int inProgressCount,
    int doneCount,
    int cancelledCount,
    List<Booking> filteredBookings,
  ) {
    if (allBookings.isEmpty) {
      return const Center(
        child: Text(
          'Aucune reservation enregistree.',
          style: TextStyle(fontStyle: FontStyle.italic),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'En attente',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(pendingCount.toString()),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'En cours',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(inProgressCount.toString()),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Terminees',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(doneCount.toString()),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 12,
              ),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Annulees',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(cancelledCount.toString()),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Filtrer par statut:'),
              const SizedBox(width: 12),
              DropdownButton<String>(
                value: _selectedFilter,
                items: _filterOptions
                    .map(
                      (s) => DropdownMenuItem(
                        value: s,
                        child: Text(s),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    _selectedFilter = value;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: filteredBookings.isEmpty
                ? const Center(
                    child: Text(
                      'Aucune reservation pour ce filtre.',
                      style: TextStyle(fontStyle: FontStyle.italic),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredBookings.length,
                    itemBuilder: (context, index) {
                      final booking = filteredBookings[index];
                      return BookingCard(
                        booking: booking,
                        trailing: DropdownButton<String>(
                          value: booking.status,
                          items: _statusOptions
                              .map(
                                (s) => DropdownMenuItem(
                                  value: s,
                                  child: Text(s),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value != null && value != booking.status) {
                              _onStatusChanged(booking, value);
                            }
                          },
                        ),
                        onTap: () => _openDetails(booking),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Booking> allBookings = BookingService.instance.bookings;

    final int pendingCount = _countByStatus(allBookings, 'En attente');
    final int inProgressCount = _countByStatus(allBookings, 'En cours');
    final int doneCount = _countByStatus(allBookings, 'Terminee');
    final int cancelledCount = _countByStatus(allBookings, 'Annulee');

    final List<Booking> filteredBookings = _applyFilter(allBookings);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard admin'),
      ),
      body: _buildBody(
        allBookings,
        pendingCount,
        inProgressCount,
        doneCount,
        cancelledCount,
        filteredBookings,
      ),
    );
  }
}
