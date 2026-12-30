import 'package:flutter/material.dart';
import 'package:mam_fua/core/constants.dart';
import 'package:mam_fua/pages/customer/data/booking.dart';

class NewBookingScreen extends StatelessWidget {
  static const String id = "new_booking_screen";
  final Booking? booking;

  const NewBookingScreen({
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
        child: Column(
          children: [
            Padding(padding: EdgeInsets.all(0)),
             Text(
                "${booking?.serviceName ?? "null"}\n"
                    " ${booking?.scheduledAt} \n"
                    "${booking?.price} \n"
                    "${booking?.addressText}"
            ),
             // const sizedBox()
            ElevatedButton(
                onPressed: (){},
                child: Text(
                  "ACCEPT"
                ),

            ),
            ElevatedButton(
                onPressed: (){},
                child: Text(
                  "Decline"
                ))
          ],



        ),
      ),
    );
  }
}
