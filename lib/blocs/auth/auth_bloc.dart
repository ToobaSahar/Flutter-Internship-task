// lib/blocs/auth/auth_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  AuthBloc() : super(AuthState.initial()) {
    on<AuthCheckRequested>(_onCheckAuth);
    on<SignInWithGoogle>((event, emit) async {
      print("➡️ SignInWithGoogle triggered");
      await _onGoogleSignIn(event, emit);
    });
    on<SignOutRequested>((event, emit) async {
      print("➡️ SignOutRequested triggered");
      await _onSignOut(event, emit);
    });
  }


  Future<void> _onCheckAuth(AuthCheckRequested event, Emitter<AuthState> emit) {
    final user = _auth.currentUser;
    if (user != null) {
      emit(AuthState.authenticated(user));
    } else {
      emit(AuthState.unauthenticated());
    }
    return Future.value();
  }
  Future<void> _onGoogleSignIn(SignInWithGoogle event, Emitter<AuthState> emit) async {
    try {
      // 🔄 Disconnect first to always ask for account
      await _googleSignIn.signOut();

      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        emit(AuthState.unauthenticated());
        return;
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        emit(AuthState.authenticated(user)); // ✅ Emits authenticated state
      } else {
        emit(AuthState.unauthenticated());
      }
    } catch (e) {
      print("Login error: $e");
      emit(AuthState.unauthenticated());
    }
  }


  Future<void> _onSignOut(SignOutRequested event, Emitter<AuthState> emit) async {
    await _auth.signOut();
    await _googleSignIn.signOut();
    emit(AuthState.unauthenticated());
  }
}
