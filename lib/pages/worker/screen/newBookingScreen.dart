import 'package:flutter/material.dart';
import 'package:mam_fua/pages/customer/data/booking.dart';
import 'package:mam_fua/pages/worker/screen/jobInProgressScreen.dart';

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
                    "${booking?.addressText} \n"
                    "${booking?.latitude}"
            ),
             // const sizedBox()
            ElevatedButton(
                onPressed: (){
                  Navigator.push(
                      context, MaterialPageRoute(
                      builder: (context)
                          => JobInProgressScreen(
                            booking: currentBooking,
                          )
                  ));
                },
                child: const Text(
                  "ACCEPT"
                ),
            ),
            ElevatedButton(
                onPressed: (){
                  Navigator.pop(context);
                },
                child: Text(
                  "Decline"
                ))
          ],



        ),
      ),
    );
  }
}
