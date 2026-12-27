import 'worker_service_price.dart';

class WorkerService {
  final String id;
  final String? workerId;
  final int serviceId;
  final String serviceName;
  final bool isActive;
  final List<WorkerServicePrice> prices;

  const WorkerService({
    required this.id,
    this.workerId,
    required this.serviceId,
    required this.serviceName,
    this.isActive = true,
    this.prices = const [],
  });
}
