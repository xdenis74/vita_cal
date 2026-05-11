import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  final SupabaseClient _client;

  AuthRepository(this._client);

  User? get currentUser => _client.auth.currentUser;
  String? get userId => currentUser?.id;
  bool get isAuthenticated => currentUser != null;

  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signUp(email: email, password: password);
  }

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// Returns both the Supabase AuthResponse and the name Apple provided
  /// (only populated on the user's first sign-in; null on subsequent ones).
  Future<({AuthResponse response, String? appleName})> signInWithApple() async {
    final rawNonce = _generateNonce();
    final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();

    final credential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
      nonce: hashedNonce,
    );

    final idToken = credential.identityToken;
    if (idToken == null) {
      throw Exception('Apple Sign In failed: no identity token');
    }

    final response = await _client.auth.signInWithIdToken(
      provider: OAuthProvider.apple,
      idToken: idToken,
      nonce: rawNonce,
    );

    // Build the display name from what Apple returned (only available on
    // first sign-in; null on all subsequent sign-ins).
    final nameParts = [
      credential.givenName?.trim(),
      credential.familyName?.trim(),
    ].where((s) => s != null && s.isNotEmpty);
    final appleName = nameParts.isNotEmpty ? nameParts.join(' ') : null;

    return (response: response, appleName: appleName);
  }

  /// Google Sign-In requires:
  /// 1. Create OAuth 2.0 credentials in Google Cloud Console
  /// 2. Set webClientId below (Web application type)
  /// 3. Set iOS client reversed ID in Info.plist CFBundleURLSchemes
  /// 4. Enable Google provider in Supabase Auth settings
  Future<AuthResponse> signInWithGoogle() async {
    const webClientId =
        '450307375261-5cupc7qnhg2cp3tnpss1iu03gb4co2mm.apps.googleusercontent.com';
    const iosClientId =
        '450307375261-5q1uaskijaoigj9a2ba89svmipr1eh3j.apps.googleusercontent.com';

    final googleSignIn = GoogleSignIn(
      clientId: iosClientId,
      serverClientId: webClientId,
    );

    // Disconnect previous sessions to avoid stale state
    try {
      await googleSignIn.signOut();
    } catch (_) {}

    final GoogleSignInAccount? googleUser;
    try {
      googleUser = await googleSignIn.signIn();
    } catch (e) {
      throw Exception('Google Sign In error: $e');
    }

    if (googleUser == null) {
      throw Exception('cancelled by user');
    }

    final googleAuth = await googleUser.authentication;
    final idToken = googleAuth.idToken;
    final accessToken = googleAuth.accessToken;

    if (idToken == null) {
      throw Exception('Google Sign In failed: no ID token');
    }

    final response = await _client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );

    return response;
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Future<void> resetPassword(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }

  Future<void> deleteAccount() async {
    if (userId == null) throw Exception('Not authenticated');

    // Delete all user data via server-side RPC function
    await _client.rpc('delete_user');

    // Sign out after data cleanup
    await _client.auth.signOut();
  }

  String _generateNonce([int length = 32]) {
    const chars =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(
      length,
      (_) => chars[random.nextInt(chars.length)],
    ).join();
  }
}
