import 'package:flutter/material.dart';
import 'package:mam_fua/pages/worker/data/repository/auth_repository.dart';

class DashboardScreen extends StatelessWidget {
  static const String id = 'dashboard_screen';
  final AuthRepository? authRepository;

  const DashboardScreen({
    super.key,
    this.authRepository

  });



  @override
  Widget build(BuildContext context) {
    final currentUser = authRepository?.currentUser;

    if (currentUser == null){
      return Text("user not logged in");
    }
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                 Text(
                   ' Hello, ${currentUser.firstName} ${currentUser.lastName}\n'
                       "You're doing great today!"
                )
              ],
            ),
            
          ),
      )
    );
  }
}
