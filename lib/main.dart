import 'package:flutter/material.dart';
import 'package:flutter_food_tracker_tb/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
  //-----------------กำหนดค่าการติดต่อกับ Project บน Supabase ที่จะทำงานด้วย-------------
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://gwidyjudlmuzhboynuel.supabase.co/rest/v1/',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imd3aWR5anVkbG11emhib3ludWVsIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzUyMDkyMDAsImV4cCI6MjA5MDc4NTIwMH0.N_kLzF73ELahYx3KdMibBN35BayLiMr_9KBYSJGUsLA',
  );

  runApp(
    FlutterFoodTracker(),
  );
}

class FlutterFoodTracker extends StatefulWidget {
  const FlutterFoodTracker({super.key});

  @override
  State<FlutterFoodTracker> createState() => _FlutterFoodTrackerState();
}

class _FlutterFoodTrackerState extends State<FlutterFoodTracker> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.promptTextTheme(
          Theme.of(context).textTheme
        ),
      ),
    );
  }
}