import 'package:flutter/material.dart';
import 'package:mam_fua/pages/customer/data/booking.dart';

class Newbookingscreen extends StatelessWidget {
  static const String id = "new_booking_screen";
  final Booking? booking;

  const Newbookingscreen({
    super.key,
    this.booking,
  });

  @override
  Widget build(BuildContext context) {
    final argsBooking = ModalRoute.of(context)?.settings.arguments as Booking?;
    final currentBooking = booking ?? argsBooking;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Details"),
      ),
      body: SafeArea(
        child: Center(
          child: currentBooking == null
              ? const Text("No booking selected")
              : Text(
                  currentBooking.basketSize ?? "Booking Details",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
        ),
      ),
    );
  }
}
