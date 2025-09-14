import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(); // optional: if you use a .env file
  await Firebase.initializeApp(); // ensure google-services.json is present
  runApp(PurpleChatApp());
}

class PurpleChatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PurpleChat',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.purple).copyWith(secondary: Colors.deepPurpleAccent),
      ),
      home: LoginScreen(),
      routes: {
        '/home': (_) => HomeScreen(),
      },
    );
  }
}
