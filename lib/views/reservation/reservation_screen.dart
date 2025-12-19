import 'package:flutter/material.dart';
import '../../services/animal_service.dart';
import '../../services/room_suggestion_service.dart';
import '../../services/booking_service.dart';
import '../../models/animal.dart';
import '../../models/room.dart';
import '../../utils/app_routes.dart';

class ReservationScreen extends StatefulWidget {
  const ReservationScreen({super.key});
  @override
  State<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends State<ReservationScreen> {
  DateTime _checkIn = DateTime.now();
  DateTime _checkOut = DateTime.now().add(const Duration(days: 1));
  bool _grooming = false;
  bool _training = false;
  bool _vetCheck = false;
  bool _isSubmitting = false;
  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  Future<void> _pickCheckInDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _checkIn,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (selected != null) {
      setState(() {
        _checkIn = selected;
        if (_checkOut.isBefore(_checkIn)) {
          _checkOut = _checkIn.add(const Duration(days: 1));
        }
      });
    }
  }

  Future<void> _pickCheckOutDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _checkOut,
      firstDate: _checkIn.add(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (selected != null) {
      setState(() {
        _checkOut = selected;
      });
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _submit() async {
    final Animal? animal = AnimalService.instance.currentAnimal;
    if (animal == null) {
      _showMessage('Veuillez d abord enregistrer un profil animal.');
      return;
    }
    if (!_checkOut.isAfter(_checkIn)) {
      _showMessage('La date de sortie doit etre apres la date d entree.');
      return;
    }
    setState(() {
      _isSubmitting = true;
    });
    final Room room = RoomSuggestionService.instance.suggestRoom(animal);
    final List<String> services = [];
    if (_grooming) {
      services.add('Toilettage');
    }
    if (_training) {
      services.add('Entrainement');
    }
    if (_vetCheck) {
      services.add('Visite veterinaire');
    }
    final booking = BookingService.instance.addBooking(
      animal: animal,
      room: room,
      checkIn: _checkIn,
      checkOut: _checkOut,
      services: services,
    );
    setState(() {
      _isSubmitting = false;
    });
    _showMessage('Reservation creee: ${room.name}');
    Navigator.pushNamed(
      context,
      AppRoutes.bookingDetails,
      arguments: booking.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final Animal? animal = AnimalService.instance.currentAnimal;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nouvelle reservation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            if (animal != null)
              Text(
                'Animal: ${animal.name}, ${animal.species}, ${animal.age} ans, ${animal.size}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              )
            else
              const Text(
                'Aucun profil animal. Veuillez en creer un avant de reserver.',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            const SizedBox(height: 24),
            const Text(
              'Dates de sejour',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              title: const Text('Date d entree'),
              subtitle: Text(_formatDate(_checkIn)),
              trailing: const Icon(Icons.calendar_today),
              onTap: _pickCheckInDate,
            ),
            ListTile(
              title: const Text('Date de sortie'),
              subtitle: Text(_formatDate(_checkOut)),
              trailing: const Icon(Icons.calendar_today),
              onTap: _pickCheckOutDate,
            ),
            const SizedBox(height: 24),
            const Text(
              'Services supplementaires',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            CheckboxListTile(
              value: _grooming,
              onChanged: (value) {
                setState(() {
                  _grooming = value ?? false;
                });
              },
              title: const Text('Toilettage'),
            ),
            CheckboxListTile(
              value: _training,
              onChanged: (value) {
                setState(() {
                  _training = value ?? false;
                });
              },
              title: const Text('Entrainement'),
            ),
            CheckboxListTile(
              value: _vetCheck,
              onChanged: (value) {
                setState(() {
                  _vetCheck = value ?? false;
                });
              },
              title: const Text('Visite veterinaire'),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _submit,
                child: Text(
                  _isSubmitting
                      ? 'Creation en cours...'
                      : 'Valider la reservation',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
