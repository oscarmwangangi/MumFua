import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:mam_fua/core/constants.dart';
import 'package:mam_fua/pages/customer/data/booking.dart';
import 'package:mam_fua/pages/worker/data/fake_user.dart';
import 'package:mam_fua/pages/worker/data/model/user.dart';

class JobInProgressScreen extends StatefulWidget {
  static const String id = "job_in_progress_screen";

  final Booking? booking;
  final User? customer;

  const JobInProgressScreen({
    super.key,
    this.booking,
    this.customer,
  });

  @override
  State<JobInProgressScreen> createState() => _JobInProgressScreenState();
}

class _JobInProgressScreenState extends State<JobInProgressScreen> {
  late LatLng workerPos;
  late LatLng destinationPos;
  late LatLng midPointPos;

  @override
  void initState() {
    super.initState();
    if (widget.booking?.latitude != null && widget.booking?.longitude != null) {
      destinationPos = LatLng(widget.booking!.latitude!, widget.booking!.longitude!);
      workerPos = LatLng(destinationPos.latitude - 0.005, destinationPos.longitude - 0.008);
    } else {
      workerPos = const LatLng(-1.2220, 36.8850);
      destinationPos = const LatLng(-1.2170, 36.8950);
    }
    midPointPos = LatLng(
      (workerPos.latitude + destinationPos.latitude) / 2,
      (workerPos.longitude + destinationPos.longitude) / 2,
    );
  }

  @override
  Widget build(BuildContext context) {
    final booking = widget.booking;


    final customer = widget.customer ??
        (booking != null ? getCustomerById(booking.customerId) : null);

    final String displayName = customer?.shortName ?? 'Null';
    final String displayArea = customer?.area ?? 'Null';
    final String displayAvatar = customer?.avatarUrl ?? '';
    final String displayPhone = customer?.phone ?? '';

    final String titleService = (booking != null)
        ? ((booking.basketSize != null && booking.basketSize!.isNotEmpty)
            ? "${booking.serviceName ?? 'N/A'} (${booking.basketSize})"
            : (booking.serviceName ?? 'N/A'))
        : "N/A";

    final String amountText = (booking != null)
        ? "KSh ${booking.price}"
        : "N/A";

    final String addressText = (booking != null && booking.addressText.isNotEmpty)
        ? booking.addressText
        : "$displayArea, Nairobi";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        title: const Text(
          'Job in Progress',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Status Title
              const Center(
                child: Text(
                  'You are on the way',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Map View Card
              Container(
                height: 230,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: FlutterMap(
                    options: MapOptions(
                      initialCenter: midPointPos,
                      initialZoom: 14.5,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate: kMapTileUrlTemplate,
                        userAgentPackageName: kMapUserAgentPackageName,
                      ),
                      CircleLayer(
                        circles: [
                          CircleMarker(
                            point: workerPos,
                            radius: 35,
                            useRadiusInMeter: false,
                            color: kPrimaryColor.withValues(alpha: 0.15),
                            borderColor: kPrimaryColor.withValues(alpha: 0.3),
                            borderStrokeWidth: 1,
                          ),
                          CircleMarker(
                            point: destinationPos,
                            radius: 35,
                            useRadiusInMeter: false,
                            color: const Color(0xFF10B981).withValues(alpha: 0.15),
                            borderColor: const Color(0xFF10B981).withValues(alpha: 0.3),
                            borderStrokeWidth: 1,
                          ),
                        ],
                      ),
                      PolylineLayer(
                        polylines: [
                          Polyline(
                            points: [
                              workerPos,
                              LatLng(workerPos.latitude + 0.001, workerPos.longitude + 0.002),
                              midPointPos,
                              LatLng(destinationPos.latitude - 0.001, destinationPos.longitude - 0.003),
                              destinationPos,
                            ],
                            strokeWidth: 4.5,
                            color: kPrimaryColor,
                          ),
                        ],
                      ),
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: workerPos,
                            width: 36,
                            height: 36,
                            child: Container(
                              decoration: const BoxDecoration(
                                color: kPrimaryColor,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.location_on, color: Colors.white, size: 22),
                            ),
                          ),
                          Marker(
                            point: midPointPos,
                            width: 28,
                            height: 28,
                            child: const Icon(Icons.location_on, color: kPrimaryColor, size: 28),
                          ),
                          Marker(
                            point: destinationPos,
                            width: 36,
                            height: 36,
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Color(0xFF10B981),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.location_on, color: Colors.white, size: 22),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Customer Profile Information Card
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.grey.shade300,
                    backgroundImage: displayAvatar.isNotEmpty
                        ? NetworkImage(displayAvatar)
                        : null,
                    child: displayAvatar.isEmpty
                        ? const Icon(Icons.person, size: 30, color: Colors.grey)
                        : null,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          displayArea,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Text(
                          addressText,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Call button
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: kPrimaryColor.withValues(alpha: 0.1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.all(10),
                    ),
                    icon: const Icon(Icons.phone, color: kPrimaryColor, size: 20),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Calling $displayName ($displayPhone)...'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  // Chat button
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: kPrimaryColor.withValues(alpha: 0.1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.all(10),
                    ),
                    icon: const Icon(Icons.chat_bubble_outline_rounded, color: kPrimaryColor, size: 20),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Opening chat with $displayName...'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Service details
              Text(
                'Service',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 4),
              Text(
                titleService,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 20),

              // Amount details
              Text(
                'Amount',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 4),
              Text(
                amountText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 32),

              // Job Completed Action Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Job marked as completed!'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Job Completed',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
