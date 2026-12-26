import 'package:latlong2/latlong.dart';
import 'worker_service.dart';
import'reviews.dart';

class MamFua {
  final String id;
  final String firstName;
  final String lastName;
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
  final LatLng position;

  // Services offered
  final List<WorkerService> services;
  final List<Review>reviews;

  const MamFua({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.profileUrl,
    this.bio,
    this.idNumber,
    this.idFrontPath,
    this.idBackPath,
    this.verificationStatus = 'pending',
    this.isAvailable = true,
    this.area,
    required this.position,
    this.services = const [],
    this.reviews = const[],
  });

  double get averageRating{
    if (reviews.isEmpty) return 0.0;

    final total = reviews.fold<int>(
      0,
          (sum, review) => sum + review.rating,
    );

    return total / reviews.length;
  }
}