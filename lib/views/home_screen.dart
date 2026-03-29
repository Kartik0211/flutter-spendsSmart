import 'package:flutter/material.dart';
import 'package:spendsmart/constants.dart';
import 'package:spendsmart/services/auth_service.dart';
import 'package:spendsmart/views/analytics_screen.dart';
import 'package:spendsmart/views/home_dashboard.dart';
import 'package:spendsmart/views/wallet_screen.dart';
import 'package:spendsmart/widgets/custom_bottom_nav.dart';
import 'package:spendsmart/widgets/add_transaction_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeDashboard(),
    const WalletScreen(),
    const AnalyticsScreen(),
    Center(
      child: ElevatedButton(
        onPressed: () async {
          await AuthService().logout();
        },
        child: const Text('Logout'),
      ),
    ), // Basic profile for logout
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _showAddTransactionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return const AddTransactionSheet();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _pages[_currentIndex],
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTransactionSheet(context),
        backgroundColor: AppColors.accentOrange,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}
