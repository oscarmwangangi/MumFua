import 'package:flutter/material.dart';
import 'package:mam_fua/pages/customer/screen/homeScreen.dart';
import 'package:mam_fua/pages/customer/screen/workerProfileScreen.dart';
import 'package:mam_fua/pages/customer/main.dart';
import 'package:mam_fua/pages/customer/screen/bookServicesScreen.dart';
import 'package:mam_fua/pages/worker/auth/loginScreen.dart';
import 'package:mam_fua/pages/worker/auth/registerScreen.dart';
import 'package:mam_fua/pages/worker/data/repository/fake_auth_repository.dart';
import 'package:mam_fua/pages/worker/data/repository/fake_booking_repository.dart';
import 'package:mam_fua/pages/worker/data/repository/fake_earnings_repository.dart';
import 'package:mam_fua/pages/worker/screen/dashboardScreen.dart';
import 'package:mam_fua/pages/worker/screen/jobInProgressScreen.dart';

void main() {
  runApp(const MumFua());
}

final authRepository = FakeAuthRepository();
final earningsRepository = FakeEarningsRepository();
final bookingRepository = FakeBookingRepository();

class MumFua extends StatelessWidget {
  const MumFua({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: HomeScreen.id,
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      routes: {
        HomeScreen.id: (context) => const HomeScreen(),

        CustomerHomeScreen.id: (context) => const CustomerHomeScreen(),

        WorkerprofileScreen.id: (context) => const WorkerprofileScreen(),

        Bookservicesscreen.id: (context) => const Bookservicesscreen(),

        JobInProgressScreen.id: (context) => const JobInProgressScreen(),

        DashboardScreen.id: (context) => DashboardScreen(
          authRepository: authRepository,
          repository: earningsRepository,
          bookingRepository: bookingRepository,
        ),

        RegisterScreen.id: (context) => RegisterScreen(
          authRepository: authRepository,
        ),

        LoginScreen.id: (context) => LoginScreen(
          authRepository: authRepository,
        ),
      },
    );
  }
}
