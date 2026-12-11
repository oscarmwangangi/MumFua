import 'package:flutter/material.dart';
import 'package:mam_fua/pages/customer/data/booing.dart';

class PaymentScreen extends StatelessWidget {
  final BookingDraft booking;

  const PaymentScreen({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Column(
        children: [
          Text('Price: KES ${booking.price}'),
          Text('Option: ${booking.optionName}'),
          Text('Address: ${booking.addressText}'),
        ],
      ),
    );
  }
}