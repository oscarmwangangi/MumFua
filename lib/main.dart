import 'package:flutter/material.dart';
import 'package:mam_fua/authentication/login.dart';
import 'package:mam_fua/pages/customer/screen/homeScreen.dart';
import 'package:mam_fua/pages/customer/screen/workerProfileScreen.dart';
import 'package:mam_fua/pages/customer/main.dart';
import 'package:mam_fua/pages/customer/screen/bookServicesScreen.dart';
import 'package:mam_fua/pages/worker/auth/registerScreen.dart';
import 'package:mam_fua/pages/worker/data/repository/fake_auth_repository.dart';

void main() {
  runApp(const MumFua());
}
final authRepository = FakeAuthRepository();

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
        LoginScreen.id: (context) => const LoginScreen(),
        CustomerHomeScreen.id: (context) => const CustomerHomeScreen(),
        WorkerprofileScreen.id: (context) => const WorkerprofileScreen(),
        Bookservicesscreen.id:(context) => const Bookservicesscreen(),

        RegisterScreen.id: (context) => RegisterScreen(
          authRepository: authRepository,
        ),
      },
    );
  }
}
