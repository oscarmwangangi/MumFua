import 'package:mam_fua/core/constants.dart';
import 'package:mam_fua/pages/customer/data/booking.dart';
import 'package:mam_fua/pages/customer/data/mamFua_repository.dart';
import 'package:mam_fua/pages/customer/data/worker_service.dart';

abstract class ServiceRepository {
  Future<List<WorkerService>> getServices();
  Future<String?> getServiceNameForBooking(Booking booking);
}

class MamFuaServiceRepository implements ServiceRepository {
  final MamFuaRepository mamFuaRepository;

  MamFuaServiceRepository({MamFuaRepository? mamFuaRepository})
      : mamFuaRepository = mamFuaRepository ?? FakeMamFuaRepository();

  @override
  Future<List<WorkerService>> getServices() async {
    final workers = await mamFuaRepository.getNearby(kDefaultUserPosition);
    final List<WorkerService> allServices = [];
    for (final worker in workers) {
      for (final service in worker.services) {
        if (!allServices.any((s) => s.serviceId == service.serviceId)) {
          allServices.add(service);
        }
      }
    }
    return allServices;
  }

  @override
  Future<String?> getServiceNameForBooking(Booking booking) async {
    final services = await getServices();
    for (final service in services) {
      if (service.serviceId == booking.serviceId) {
        return service.serviceName;
      }
    }
    return null;
  }
}
