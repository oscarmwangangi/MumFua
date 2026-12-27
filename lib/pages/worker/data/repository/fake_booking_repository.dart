import 'package:mam_fua/pages/customer/data/booking.dart';
import '../fake_booking.dart';
import './booking_repository.dart';

class FakeBookingRepository implements BookingRepository {
  final List<Booking> _bookings = List.from(fakeBookings);

  @override
  Future<List<Booking>> jobToday(String workerId) async {
    await Future.delayed(const Duration(seconds: 1));
    final now = DateTime.now();
    return _bookings.where((t) {
      final isToday = t.scheduledAt.year == now.year &&
          t.scheduledAt.month == now.month &&
          t.scheduledAt.day == now.day;
      return t.workerId == workerId && isToday;
    }).toList();
  }

  @override
  Future<List<Booking>> jobCompleted(String workerId) async {
    await Future.delayed(const Duration(seconds: 1));
    return _bookings
        .where((t) => t.workerId == workerId && t.status == BookingStatus.completed)
        .toList();
  }

  @override
  Future<List<Booking>> upcomingJob(String workerId) async {
    await Future.delayed(const Duration(seconds: 1));
    final now = DateTime.now();
    return _bookings.where((t) {
      return t.workerId == workerId &&
          t.scheduledAt.isAfter(now) &&
          t.status != BookingStatus.completed &&
          t.status != BookingStatus.cancelled;
    }).toList();
  }
}
