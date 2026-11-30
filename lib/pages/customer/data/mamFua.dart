import 'package:latlong2/latlong.dart';
import 'worker_service.dart';

class MamFua {
  final String id;
  final String name;
  final String? profileUrl;
  final String? bio;

  // Identification
  final String? idNumber;
  final String? idFrontPath;
  final String? idBackPath;

  // Verification
  final String verificationStatus;

  // Availability
  final bool isAvailable;

  // Location
  final String? area;
  final LatLng? position;

  // Services offered
  final List<WorkerService> services;

  const MamFua({
    required this.id,
    required this.name,
    this.profileUrl,
    this.bio,
    this.idNumber,
    this.idFrontPath,
    this.idBackPath,
    this.verificationStatus = 'pending',
    this.isAvailable = true,
    this.area,
    this.position,
    this.services = const [],
  });
}