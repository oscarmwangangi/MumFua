class Review {
  final String id;
  final String bookingId;
  final String customerId;
  final String workerId;
  final int rating;
  final String? comment;
  final DateTime createdAt;

  // Display field obtained from the users table
  final String? customerName;

  const Review({
    required this.id,
    required this.bookingId,
    required this.customerId,
    required this.workerId,
    required this.rating,
    this.comment,
    required this.createdAt,
    this.customerName,
  });
}