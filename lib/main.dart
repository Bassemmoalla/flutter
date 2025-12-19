import 'package:flutter/material.dart';
import 'themes/app_theme.dart';
import 'utils/app_routes.dart';
import 'views/auth/login_screen.dart';
import 'views/auth/register_screen.dart';
import 'views/home/home_screen.dart';
import 'views/animal/animal_profile_screen.dart';
import 'views/reservation/reservation_screen.dart';
import 'views/booking/booking_list_screen.dart';
import 'views/booking/booking_details_screen.dart';
import 'views/admin/admin_dashboard_screen.dart';

void main() {
  runApp(const HotelDesAnimauxApp());
}

class HotelDesAnimauxApp extends StatelessWidget {
  const HotelDesAnimauxApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hotel des Animaux',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.register: (_) => const RegisterScreen(),
        AppRoutes.home: (_) => const HomeScreen(),
        AppRoutes.animalProfile: (_) => const AnimalProfileScreen(),
        AppRoutes.reservation: (_) => const ReservationScreen(),
        AppRoutes.bookingList: (_) => const BookingListScreen(),
        AppRoutes.bookingDetails: (_) => const BookingDetailsScreen(),
        AppRoutes.adminDashboard: (_) => const AdminDashboardScreen(),
      },
    );
  }
}
