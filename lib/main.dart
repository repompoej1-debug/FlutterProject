import 'package:flutter/material.dart';
import 'RideCrewConnect.dart'; // Import your screen file
import 'login.dart'; // Import your login screen file
import 'Home.dart';
import 'Riders.dart';
import 'Profile.dart';
import 'ChatScreen.dart';
import 'Rides.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ride Crew Connect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const RideCrewConnect(),
        '/login': (context) => const AuthScreen(),
        '/home': (context) => const DashboardScreen(),
        '/riders': (context) => const RidersDiscoveryScreen(),
        '/rides': (context) => const CreateRideScreen(),
        '/chat': (context) => const ChatScreen(),
        '/profile': (context) => const Profile(),
      },
    );
  }
}
