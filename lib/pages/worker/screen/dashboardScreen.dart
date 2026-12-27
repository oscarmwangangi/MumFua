import 'package:flutter/material.dart';
import 'package:mam_fua/pages/worker/data/repository/auth_repository.dart';
import 'package:mam_fua/pages/worker/data/repository/earnings_repository.dart';

class DashboardScreen extends StatelessWidget {
  static const String id = 'dashboard_screen';
  final AuthRepository? authRepository;
  final EarningsRepository? repository;

  const DashboardScreen({
    super.key,
    this.authRepository,
    this.repository,
  });

  @override
  Widget build(BuildContext context) {
    final currentUser = authRepository?.currentUser;

    if (currentUser == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Dashboard'),
        ),
        body: const Center(
          child: Text("User not logged in"),
        ),
      );
    }

    final getBalance = repository?.getBalance(currentUser.id);
    final todaysEarning = repository?.todaysEarning(currentUser.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, ${currentUser.firstName} ${currentUser.lastName}\n'
                "You're doing great today!",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              if (getBalance != null)
                FutureBuilder<int>(
                  future: getBalance,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    }
                    if (snapshot.hasError) {
                      return const Text('Error loading balance');
                    }
                    final balance = snapshot.data ?? 0;
                    return Text(
                      'Earnings Balance: KSh $balance',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  },
                ),
              const SizedBox(height: 12),
              if (todaysEarning != null)
                FutureBuilder<int>(
                  future: todaysEarning,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    }
                    if (snapshot.hasError) {
                      return const Text("Error loading today's earnings");
                    }
                    final earning = snapshot.data ?? 0;
                    return Text(
                      "Today's Earnings: KSh $earning",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
