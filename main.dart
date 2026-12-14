import 'package:flutter/material.dart';
import 'screens/room_list_screen.dart';

void main() {
  runApp(const TravelChecklistApp());
}

class TravelChecklistApp extends StatelessWidget {
  const TravelChecklistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel Packing Checklist',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const RoomListScreen(),
    );
  }
}
