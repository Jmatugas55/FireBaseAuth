import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase safely for Web and Mobile
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyCtWRMbK-mj2mLIpC_Q0QkiRH-PJVt5M0w",
      authDomain: "myfirebaseauth-9e352.firebaseapp.com",
      projectId: "myfirebaseauth-9e352",
      storageBucket: "myfirebaseauth-9e352.appspot.com", // FIXED
      messagingSenderId: "678736618184",
      appId: "1:678736618184:web:053cd8b1044ff41809bbfd",
      measurementId: "G-GW3XJTVZEZ",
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
      title: 'Firebase Auth Debug',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const InitWrapper(),
    );
  }
}

/// Ensures Firebase is initialized before building AuthWrapper
class InitWrapper extends StatelessWidget {
  const InitWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: "AIzaSyCtWRMbK-mj2mLIpC_Q0QkiRH-PJVt5M0w",
          authDomain: "myfirebaseauth-9e352.firebaseapp.com",
          projectId: "myfirebaseauth-9e352",
          storageBucket: "myfirebaseauth-9e352.appspot.com", // FIXED
          messagingSenderId: "678736618184",
          appId: "1:678736618184:web:053cd8b1044ff41809bbfd",
          measurementId: "G-GW3XJTVZEZ",
        ),
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Text("Firebase init error:\n${snapshot.error}"),
            ),
          );
        }
        return const AuthWrapper();
      },
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData) {
          return const HomeScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
