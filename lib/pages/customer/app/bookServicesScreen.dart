import 'package:flutter/material.dart';
import 'package:mam_fua/core/reusable/custom_app_bar.dart';
class Bookservicesscreen extends StatelessWidget {
  
  static const String id = "book_services_screen";
  const Bookservicesscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          title: "Book Service"
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [

        ],
      ),
    );
  }
}
