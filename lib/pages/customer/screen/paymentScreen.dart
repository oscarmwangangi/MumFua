
import 'package:flutter/material.dart';
import 'package:mam_fua/core/constants.dart';
import 'package:mam_fua/core/reusable/book_button.dart';
import 'package:mam_fua/core/reusable/custom_app_bar.dart';
import 'package:mam_fua/pages/customer/data/booking.dart';

class PaymentScreen extends StatefulWidget {
  final BookingDraft booking;

  const PaymentScreen({
    super.key,
    required this.booking,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final TextEditingController _phoneController = TextEditingController();

  String selectedPaymentMethod = 'mpesa';

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _payNow() {
    final phone = _phoneController.text.trim();

    if (phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your M-Pesa phone number'),
        ),
      );
      return;
    }

    // TODO: Connect to your backend to initiate M-Pesa STK Push.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Payment integration coming soon'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final booking = widget.booking;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: const CustomAppBar(
        title: 'Payment',
        iconMenu: Icons.arrow_back,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Booking summary
            _buildBookingSummary(booking),

            const SizedBox(height: 24),

            // Payment method
            const Text(
              'Pay With',
              style: kCardTitleTextStyle,
            ),

            const SizedBox(height: 12),

            _buildMpesaOption(),

            const SizedBox(height: 20),

            // M-Pesa instructions
            _buildMpesaInstructions(),

            const SizedBox(height: 16),

            // Phone number
            const Text(
              'M-Pesa Phone Number',
              style: kCardTitleTextStyle,
            ),

            const SizedBox(height: 8),

            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: 'e.g. 0712345678',
                prefixIcon: const Icon(Icons.phone_android),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 28),

            // Pay button
            SizedBox(
              width: double.infinity,
              child: BookButton(
                text: 'Pay KES ${booking.price}',
                onPressed: _payNow,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Booking summary
  Widget _buildBookingSummary(BookingDraft booking) {
    return Card(
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Booking Summary',
              style: kCardTitleTextStyle,
            ),

            const SizedBox(height: 16),

            _summaryRow('Selected option', booking.workerService ?? "n/a"),

            _summaryRow('Pickup address', booking.addressText),

            const Divider(height: 24),

            _summaryRow(
              'Total Amount',
              'KES ${booking.price}',
              isBold: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(
      String title,
      String value, {
        bool isBold = false,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // M-Pesa payment option
  Widget _buildMpesaOption() {
    final isSelected = selectedPaymentMethod == 'mpesa';

    return InkWell(
      onTap: () {
        setState(() {
          selectedPaymentMethod = 'mpesa';
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? kPrimaryColor : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.account_balance_wallet,
              color: Colors.green,
              size: 30,
            ),

            const SizedBox(width: 12),

            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'M-Pesa',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'Pay securely using M-Pesa',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: isSelected ? kPrimaryColor : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

  // M-Pesa instructions
  Widget _buildMpesaInstructions() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Lipa na M-Pesa',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          SizedBox(height: 8),

          Text(
            'An STK Push request will be sent to your phone. '
                'Enter your M-Pesa PIN to complete the payment.',
            style: TextStyle(
              color: Colors.black54,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
