import 'package:flutter/material.dart';
import 'formpage.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDlQJjowF4OEkfVojaqLPhiHO5wOesA4vk",
      authDomain: "interlink-4abef.firebaseapp.com",
      projectId: "interlink-4abef",
      storageBucket: "interlink-4abef.firebasestorage.app",
      messagingSenderId: "50417161311",
      appId: "1:50417161311:web:f7d1f9b5611e7264efb7ea",
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Firebase Form Demo',
      home: const FormPage(),
    );
  }
}
