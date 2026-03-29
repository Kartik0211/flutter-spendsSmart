import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spendsmart/constants.dart';
import 'package:spendsmart/services/auth_service.dart';
import 'package:spendsmart/views/home_screen.dart';
import 'package:spendsmart/views/login_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService().authStateChanges,
      builder: (context, snapshot) {
        // We add a brief delay visually if we want, but StreamBuilder resolves quickly.
        if (snapshot.connectionState == ConnectionState.active) {
          User? user = snapshot.data;
          // If the user is logged in, navigate to Home directly.
          if (user == null) {
            return const LoginScreen();
          } else {
            return const HomeScreen();
          }
        }
        
        // While checking auth state, show a splash design
        return Scaffold(
          backgroundColor: AppColors.darkNavy,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.account_balance_wallet,
                  size: 100,
                  color: AppColors.primaryPurple,
                ),
                const SizedBox(height: 24),
                Text(
                  'SpendSmart',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 48),
                const CircularProgressIndicator(
                  color: AppColors.accentOrange,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
