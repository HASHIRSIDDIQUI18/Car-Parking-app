import 'package:flutter/material.dart';
import 'screens/splash.dart';
import 'screens/onboarding.dart';
import 'screens/login.dart';
import 'screens/signup.dart';
import 'screens/forget_password.dart';
import 'screens/home.dart';
import 'screens/search.dart';
import 'screens/parking_details.dart';
import 'screens/booking.dart';
import 'screens/history.dart';
import 'screens/payment.dart';
import 'screens/profile.dart';

void main() {
  runApp(const ParkingFinderApp());
}

class ParkingFinderApp extends StatefulWidget {
  const ParkingFinderApp({super.key});

  @override
  State<ParkingFinderApp> createState() => _ParkingFinderAppState();
}

class _ParkingFinderAppState extends State<ParkingFinderApp> {
  int _currentIndex = 0;

  void _onNavItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ParkFinder - Parking Made Easy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue.shade600,
          brightness: Brightness.light,
        ).copyWith(
          primary: Colors.blue.shade700,
          secondary: Colors.blue.shade300,
          tertiary: Colors.blue.shade900,
          surface: Colors.white,
          background: Colors.grey.shade50,
          onPrimary: Colors.white,
          onSecondary: Colors.black,
          onSurface: Colors.black87,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/forget-password': (context) => const ForgetPasswordScreen(),
        '/home': (context) => MainScreen(currentIndex: _currentIndex, onNavTapped: _onNavItemTapped),
        '/search': (context) => const SearchScreen(),
        '/parking-details': (context) => const ParkingDetailsScreen(),
        '/booking': (context) => const BookingScreen(),
        '/payment': (context) => const PaymentScreen(),
        '/history': (context) => const HistoryScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}

class MainScreen extends StatelessWidget {
  final int currentIndex;
  final Function(int) onNavTapped;

  const MainScreen({
    super.key,
    required this.currentIndex,
    required this.onNavTapped,
  });

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const HomeScreen(),
      const SearchScreen(),
      const HistoryScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onNavTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_outlined),
            activeIcon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
