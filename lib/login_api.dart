import 'package:google_sign_in/google_sign_in.dart';

class LoginApi {
  static final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>['email'],
  );

  // Sign-in method
  static Future<GoogleSignInAccount?> login() async {
    try {
      GoogleSignInAccount? user = await _googleSignIn.signIn();
      return user;
    } catch (error) {
      print("Error during sign-in: $error");
      return null;
    }
  }

  // Sign-out method
  static Future signOut() async {
    await _googleSignIn.signOut();
  }
}
