import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'home.dart'; // Import the HomeScreen to navigate after sign-in

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  GoogleSignInAccount? _user;
  bool _isSigningIn = false;

  // API URL for backend
  // final String apiUrl = 'http://192.168.0.110/google/insert.php';
  final String apiUrl = 'http://192.168.0.110/google/insert.php';


  // Sign-in method
  Future<void> _signIn() async {
    setState(() {
      _isSigningIn = true;
    });

    try {
      print("Attempting to sign in...");
      final user = await GoogleSignIn().signIn();

      // Check if user is null (user cancelled the login)
      if (user == null) {
        print("User cancelled the sign-in");
        setState(() {
          _isSigningIn = false;
        });
        return;  // Stay on the login screen if cancelled
      }

      print("Sign-in completed.");

      setState(() {
        _user = user;
        _isSigningIn = false;
      });

      if (_user != null) {
        print('Signed in successfully');
        print('Display Name: ${_user!.displayName}');
        print('Email: ${_user!.email}');
        // print('Google ID: ${_user!.id}');

        // Send the user data to the PHP backend
        await _sendUserDataToApi(
          _user!.id,
          _user!.email,
          _user!.displayName!,
        );

        // Navigate to HomeScreen if login is successful
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => HomeScreen(userEmail: _user!.email),
          ),
        );
      }
    } catch (error) {
      print("Error during sign-in: $error");
      setState(() {
        _isSigningIn = false;
      });
    }
  }

  // Method to send user data to the PHP API
  Future<void> _sendUserDataToApi(String googleId, String email, String name) async {
  try {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'google_id': googleId,
        'email': email,
        'name': name,
      }),
    );

    // Clean up the response by removing any unwanted characters like <br /> or extra whitespace
    String responseBody = response.body.trim();
    
    // Ensure that the response is valid JSON
    if (responseBody.isNotEmpty && responseBody.startsWith("{") && responseBody.endsWith("}")) {
      final responseData = json.decode(responseBody);
      
      if (responseData['status'] == 'success') {
        print('User data sent successfully: ${responseData['message']}');
      } else {
        print('Failed to send user data: ${responseData['message']}');
      }
    } else {
      print('Invalid response format: $responseBody');
    }
  } catch (error) {
    print('Error sending user data to API: $error');
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Google Login')),
      body: Center(
        child: _isSigningIn
            ? const CircularProgressIndicator() // Show loading indicator while signing in
            : ElevatedButton(
                onPressed: _signIn,
                child: const Text('Sign in with Google'),
              ),
      ),
    );
  }
}