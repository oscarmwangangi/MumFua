enum BookingStatus {
  pending,
  accepted,
  inProgress,
  completed,
  declined,
  cancelled,
}

class BookingDraft {
  final String workerId;
  final String workerServiceId;
  final String workerServicePriceId;

  final int serviceId;
  final String optionName;
  final String? workerService;

  final DateTime scheduledAt;

  final String addressText;
  final double? latitude;
  final double? longitude;
  final String? notes;

  final int price;

  const BookingDraft({
    required this.workerId,
    required this.workerServiceId,
    required this.workerServicePriceId,
    required this.serviceId,
    required this.optionName,
    this.workerService,
    required this.scheduledAt,
    required this.addressText,
    this.latitude,
    this.longitude,
    this.notes,
    required this.price,
  });
}

/// Full model representing a record in the SQL 'bookings' table
class Booking {
  final String id;
  final String customerId;
  final String workerId;
  final String? workerServicePriceId;
  final int serviceId;
  final String? serviceName;
  final String? basketSize;

  final DateTime scheduledAt;
  final String addressText;
  final double? latitude;
  final double? longitude;
  final String? notes;

  final int price;
  final int commissionAmount;
  final int workerEarning;

  final BookingStatus status;
  final String? cancelReason;

  final DateTime createdAt;
  final DateTime? acceptedAt;
  final DateTime? completedAt;

  const Booking({
    required this.id,
    required this.customerId,
    required this.workerId,
    this.workerServicePriceId,
    required this.serviceId,
    this.serviceName,
    this.basketSize,
    required this.scheduledAt,
    required this.addressText,
    this.latitude,
    this.longitude,
    this.notes,
    required this.price,
    this.commissionAmount = 0,
    this.workerEarning = 0,
    this.status = BookingStatus.pending,
    this.cancelReason,
    required this.createdAt,
    this.acceptedAt,
    this.completedAt,
  });
}
