import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

class FacebookSignInService {
  static Future<User?> signInWithFacebook() async {
    try {
      final LoginResult result = await FacebookAuth.instance.login();

      if (result.status == LoginStatus.success) {
        final accessToken = result.accessToken;
        final credential = FacebookAuthProvider.credential(accessToken!.token);

        final userCredential = await FirebaseAuth.instance.signInWithCredential(
          credential,
        );
        return userCredential.user;
      } else {
        print('❌ Facebook login failed: ${result.status}');
        return null;
      }
    } catch (e) {
      print('🔥 Facebook Sign-In Error: $e');
      return null;
    }
  }

  static Future<void> signOut() async {
    await FacebookAuth.instance.logOut();
    await FirebaseAuth.instance.signOut();
  }
}
