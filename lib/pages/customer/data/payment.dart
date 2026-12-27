enum PaymentMethod { mpesa, card }

enum PaymentStatus { pending, paid, failed, refunded }

class Payment {
  final String id;
  final String bookingId;
  final int amount;
  final PaymentMethod method;
  final String? phone;
  final PaymentStatus status;
  final String? checkoutRequestId;
  final String? mpesaReceipt;
  final String? failureReason;
  final DateTime createdAt;
  final DateTime? paidAt;

  const Payment({
    required this.id,
    required this.bookingId,
    required this.amount,
    this.method = PaymentMethod.mpesa,
    this.phone,
    this.status = PaymentStatus.pending,
    this.checkoutRequestId,
    this.mpesaReceipt,
    this.failureReason,
    required this.createdAt,
    this.paidAt,
  });
}
