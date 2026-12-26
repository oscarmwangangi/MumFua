import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:mam_fua/pages/customer/data/mamFua.dart';
import 'package:mam_fua/pages/customer/data/worker_service.dart';
import 'package:mam_fua/pages/customer/data/worker_service_price.dart';
import 'package:mam_fua/pages/customer/data/reviews.dart';

abstract class MamFuaRepository{
  Future<List<MamFua>> getNearby(LatLng userPosition);

}

class FakeMamFuaRepository implements MamFuaRepository {

  @override
  Future<List<MamFua>> getNearby(LatLng userPosition) async {
    await Future.delayed(
      const Duration(seconds: 1),
    );

    return [
      MamFua(
        id: 'worker-001',
        firstName: 'Mary',
        lastName: 'Wanjiku',
        profileUrl: 'https://example.com/mary.jpg',
        bio: 'Experienced cleaner and laundry specialist.',
        verificationStatus: 'verified',
        isAvailable: true,
        area: 'Kasarani, Nairobi',
        position: LatLng(-1.2185, 36.8970),
        services: [
          // Clothes Washing
          WorkerService(
            id: 'ws-001',
            serviceId: 1,
            serviceName: 'Clothes Washing',
            prices: [
              WorkerServicePrice(
                id: 'price-001',
                optionName: 'Small Basket',
                price: 300,
              ),
              WorkerServicePrice(
                id: 'price-002',
                optionName: 'Medium Basket',
                price: 500,
              ),
              WorkerServicePrice(
                id: 'price-003',
                optionName: 'Large Basket',
                price: 700,
              ),
            ],
          ),


          // House Cleaning
          WorkerService(
            id: 'ws-002',
            serviceId: 2,
            serviceName: 'House Cleaning',
            prices: [
              WorkerServicePrice(
                id: 'price-004',
                optionName: 'Bedsitter',
                price: 500,
              ),
              WorkerServicePrice(
                id: 'price-005',
                optionName: 'One Bedroom',
                price: 1000,
              ),
              WorkerServicePrice(
                id: 'price-006',
                optionName: 'Two Bedrooms',
                price: 1500,
              ),
            ],
          ),

          // Utensils Washing
          WorkerService(
            id: 'ws-003',
            serviceId: 3,
            serviceName: 'Utensils Washing',
            prices: [
              WorkerServicePrice(
                id: 'price-007',
                optionName: 'Small Quantity',
                price: 200,
              ),
              WorkerServicePrice(
                id: 'price-008',
                optionName: 'Medium Quantity',
                price: 350,
              ),
              WorkerServicePrice(
                id: 'price-009',
                optionName: 'Large Quantity',
                price: 500,
              ),
            ],
          ),
        ],
          reviews: [
            Review(
              id: 'review-001',
              bookingId: 'booking-001',
              customerId: 'customer-001',
              workerId: 'worker-001',
              rating: 5,
              comment: 'Mary did an excellent job. Very professional!',
              customerName: 'John Kamau',
              createdAt: DateTime(2026, 11, 20),
            ),
            Review(
              id: 'review-002',
              bookingId: 'booking-002',
              customerId: 'customer-002',
              workerId: 'worker-001',
              rating: 4,
              comment: 'Good cleaning service. I would book again.',
              customerName: 'Faith Njeri',
              createdAt: DateTime(2026, 11, 25),
            ),
          ],



      ),

      MamFua(
        id: 'worker-002',
        firstName: 'Jane',
        lastName: 'Njeri',
        profileUrl: 'https://example.com/jane.jpg',
        bio: 'Professional laundry and ironing service provider.',
        verificationStatus: 'verified',
        isAvailable: true,
        area: 'Roysambu, Nairobi',
        position: LatLng(-1.2175, 36.8840),
        services: [
          WorkerService(
            id: 'ws-004',
            serviceId: 1,
            serviceName: 'Clothes Washing',
            prices: [
              WorkerServicePrice(
                id: 'price-010',
                optionName: 'Small Basket',
                price: 350,
              ),
              WorkerServicePrice(
                id: 'price-011',
                optionName: 'Medium Basket',
                price: 550,
              ),
            ],
          ),
          WorkerService(
            id: 'ws-005',
            serviceId: 4,
            serviceName: 'Ironing',
            prices: [
              WorkerServicePrice(
                id: 'price-012',
                optionName: 'Per Item',
                price: 50,
              ),
            ],
          ),
        ],
        reviews: [
          Review(
            id: 'review-003',
            bookingId: 'booking-003',
            customerId: 'customer-003',
            workerId: 'worker-002',
            rating: 5,
            comment: 'Very reliable and punctual.',
            customerName: 'Peter Mwangi',
            createdAt: DateTime(2026, 11, 28),
          ),
        ],
      ),

    ];
  }
}