// lib/pages/login_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/auth/auth_bloc.dart';
import '../blocs/auth/auth_event.dart';
import '../blocs/auth/auth_state.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.unauthenticated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Login failed")),
            );
          }
          // ✅ DO NOT navigate to Dashboard here
          // Let AuthGate (in main.dart) handle that
        },
        child: Center(
          child:ElevatedButton(
            onPressed: () {
              context.read<AuthBloc>().add(SignInWithGoogle());
            },
            child: const Text("Sign in with Google"),
          )


        ),
      ),
    );
  }
}
