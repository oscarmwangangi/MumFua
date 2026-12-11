
class BookingDraft {
  final String workerId;
  final String workerServiceId;
  final String workerServicePriceId;

  final int serviceId;
  final String optionName;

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
    required this.scheduledAt,
    required this.addressText,
    this.latitude,
    this.longitude,
    this.notes,
    required this.price,
  });
}
