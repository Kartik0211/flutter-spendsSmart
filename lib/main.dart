import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:spendsmart/constants.dart';
import 'package:spendsmart/views/splash_screen.dart';
import 'package:spendsmart/viewmodels/transaction_provider.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    // If the user hasn't run flutterfire configure yet, this will throw a 
    // "No Firebase App '[DEFAULT]' has been created" error
    // Once configured, it should look like: await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

  } catch (e) {
    debugPrint('\n\n=== FIREBASE NOT CONFIGURED ===');
    debugPrint('Please run "flutterfire configure" in the terminal.');
    debugPrint('Error details: $e\n===============================\n');
  }
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TransactionProvider()),
      ],
      child: const SpendSmartApp(),
    ),
  );
}

class SpendSmartApp extends StatelessWidget {
  const SpendSmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpendSmart',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
