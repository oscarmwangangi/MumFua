
import 'package:mam_fua/pages/customer/data/booking.dart';

abstract class BookingRepository {

  Future<List<Booking>> jobToday(String workerId );

  Future<List<Booking>>jobCompleted(String workerId);

  Future<List<Booking>> upcomingJob(String workerId);





}





//

