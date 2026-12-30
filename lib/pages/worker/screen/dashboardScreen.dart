import 'package:flutter/material.dart';
import 'package:mam_fua/pages/customer/data/booking.dart';
import 'package:mam_fua/pages/customer/data/mamFua_repository.dart';
import 'package:mam_fua/pages/worker/data/repository/auth_repository.dart';
import 'package:mam_fua/pages/worker/data/repository/booking_repository.dart';
import 'package:mam_fua/pages/worker/data/repository/earnings_repository.dart';
import 'package:mam_fua/pages/worker/screen/newBookingScreen.dart';

class DashboardScreen extends StatelessWidget {
  static const String id = 'dashboard_screen';
  final AuthRepository? authRepository;
  final EarningsRepository? repository;
  final BookingRepository? bookingRepository;
  final MamFuaRepository? mamFuaRepository;

  const DashboardScreen({
    super.key,
    this.authRepository,
    this.repository,
    this.bookingRepository,
    this.mamFuaRepository,
  });

  String _formatDateTime(DateTime dt) {
    final hourStr = dt.hour.toString().padLeft(2, '0');
    final minStr = dt.minute.toString().padLeft(2, '0');
    return "${dt.day}/${dt.month}/${dt.year} at $hourStr:$minStr";
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = authRepository?.currentUser;

    if (currentUser == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Dashboard'),
        ),
        body: const Center(
          child: Text("User not logged in"),
        ),
      );
    }

    final getBalance = repository?.getBalance(currentUser.id);
    final todaysEarning = repository?.todaysEarning(currentUser.id);
    final jobToday = bookingRepository?.jobToday(currentUser.id);
    final jobCompleted = bookingRepository?.jobCompleted(currentUser.id);
    final upcomingJob = bookingRepository?.upcomingJob(currentUser.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                currentUser.avatarUrl ?? '',
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.person, size: 50);
                },

              ),
              Text(


                'Hello, ${currentUser.firstName} ${currentUser.lastName}\n'
                "You're doing great today!",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              if (getBalance != null)
                FutureBuilder<int>(
                  future: getBalance,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    }
                    if (snapshot.hasError) {
                      return const Text('Error loading balance');
                    }
                    final balance = snapshot.data ?? 0;
                    return Text(
                      'Earnings Balance: KSh $balance',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  },
                ),
              const SizedBox(height: 12),
              if (todaysEarning != null)
                FutureBuilder<int>(
                  future: todaysEarning,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    }
                    if (snapshot.hasError) {
                      return const Text("Error loading today's earnings");
                    }
                    final earning = snapshot.data ?? 0;
                    return Text(
                      "Today's Earnings: KSh $earning",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  },
                ),
              const SizedBox(height: 12),
              if (jobToday != null)
                FutureBuilder<List<Booking>>(
                  future: jobToday,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    }
                    if (snapshot.hasError) {
                      return const Text("Error loading today's jobs");
                    }
                    final jobs = snapshot.data ?? [];
                    return Text(
                      "Jobs today: ${jobs.length}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  },
                ),
              const SizedBox(height: 12),
              if (jobCompleted != null)
                FutureBuilder<List<Booking>>(
                  future: jobCompleted,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    }
                    if (snapshot.hasError) {
                      return const Text("Error loading completed jobs");
                    }
                    final jobs = snapshot.data ?? [];
                    return Text(
                      "Jobs Completed: ${jobs.length}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  },
                ),
              const SizedBox(height: 20),
              if (upcomingJob != null)
                FutureBuilder<List<Booking>>(
                  future: upcomingJob,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    }
                    if (snapshot.hasError) {
                      return const Text("Error loading upcoming jobs");
                    }
                    final jobs = snapshot.data ?? [];

                    if (jobs.isEmpty) {
                      return const Text(
                        "Upcoming Jobs: None",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Upcoming Jobs (${jobs.length})",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ...jobs.map((job) {
                          final serviceName = job.serviceName ?? 'Service';
                          final title = (job.basketSize != null && job.basketSize!.isNotEmpty)
                              ? "$serviceName (${job.basketSize})"
                              : serviceName;
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => NewBookingScreen(
                                    booking: job,
                                  ),
                                ),
                              );
                            },
                            child: Card(
                              margin: const EdgeInsets.only(bottom: 10),
                              elevation: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          title,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        Text(
                                          "KSh ${job.price}",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                            color: Color(0xFF087443),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        const Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
                                        const SizedBox(width: 4),
                                        Expanded(
                                          child: Text(
                                            job.addressText,
                                            style: const TextStyle(color: Colors.black87),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        const Icon(Icons.access_time, size: 16, color: Colors.grey),
                                        const SizedBox(width: 4),
                                        Text(
                                          _formatDateTime(job.scheduledAt),
                                          style: const TextStyle(color: Colors.black87),
                                        ),
                                      ],
                                    ),
                                    if (job.notes != null && job.notes!.isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Icon(Icons.note_outlined, size: 16, color: Colors.grey),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              "Note: ${job.notes}",
                                              style: const TextStyle(
                                                color: Colors.black54,
                                                fontStyle: FontStyle.italic,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
