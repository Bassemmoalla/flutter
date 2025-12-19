import 'package:flutter/material.dart';
import '../../utils/app_routes.dart';
import '../../services/auth_service.dart';
import '../../services/animal_service.dart';
import '../../models/animal.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/animal_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _goToAnimalProfile(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.animalProfile).then((_) {
      setState(() {});
    });
  }

  void _goToReservation(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.reservation);
  }

  void _goToBookingList(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.bookingList);
  }

  Future<void> _goToAdminDashboard(BuildContext context) async {
    final TextEditingController controller = TextEditingController();
    final bool? isOk = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Acces admin'),
          content: TextField(
            controller: controller,
            obscureText: true,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Mot de passe',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                if (controller.text == '11171675') {
                  Navigator.of(dialogContext).pop(true);
                } else {
                  Navigator.of(dialogContext).pop(false);
                }
              },
              child: const Text('Valider'),
            ),
          ],
        );
      },
    );
    if (!mounted) return;
    if (isOk == true) {
      Navigator.pushNamed(context, AppRoutes.adminDashboard);
    } else if (isOk == false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mot de passe incorrect'),
        ),
      );
    }
  }

  void _logout() {
    AuthService.instance.logout();
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    final Animal? animal = AnimalService.instance.currentAnimal;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hotel des Animaux'),
        actions: [
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.indigo.shade500,
                  Colors.indigo.shade400,
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.pets,
                  color: Colors.white,
                  size: 40,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Bienvenue a l\'Hotel des Animaux',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Hebergement securise, suivi du sejour, et gestion simple des reservations.',
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          AnimalCard(animal: animal),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Actions rapides',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    label: 'Profil de mon animal',
                    onPressed: () => _goToAnimalProfile(context),
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    label: 'Reserver maintenant',
                    onPressed: () => _goToReservation(context),
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    label: 'Historique des reservations',
                    onPressed: () => _goToBookingList(context),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => _goToAdminDashboard(context),
                    child: const Text('Tableau de bord admin'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
