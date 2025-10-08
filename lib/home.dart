import 'package:flutter/material.dart';
import 'login_api.dart'; // Import the LoginApi to handle sign-out
import 'login.dart'; // Import the LoginScreen to navigate back to the login screen

class HomeScreen extends StatelessWidget {
  final String userEmail;

  const HomeScreen({Key? key, required this.userEmail}) : super(key: key);

  // Sign-out method
  Future<void> _signOut(BuildContext context) async {
    try {
      await LoginApi.signOut();
      // After sign-out, navigate back to LoginScreen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    } catch (error) {
      print("Error during sign-out: $error");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome to the Home Screen\nYour email: $userEmail',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _signOut(context), // Trigger signOut when pressed
              child: const Text('Sign Out'),
            ),
          ],
        ),
      ),
    );
  }
}
