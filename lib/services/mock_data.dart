import '../models/parking_space.dart';
import '../models/booking.dart';

// Simple User model for mock data
class User {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? vehiclePlate;
  final List<String> favoriteLocations;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.vehiclePlate,
    this.favoriteLocations = const [],
  });
}

// Mock user data
final User mockUser = User(
  id: 'user1',
  name: 'John Doe',
  email: 'john.doe@email.com',
  phone: '+1 (555) 123-4567',
  vehiclePlate: 'ABC-123',
);

// Mock data service class
class MockDataService {
  static List<ParkingSpace> getParkingSpaces() {
    return List.from(mockParkingSpaces);
  }

  static List<ParkingSpace> getNearbyParkingSpaces(double lat, double lng, double radiusKm) {
    // Simple distance calculation (not accurate, just for demo)
    return mockParkingSpaces.where((space) {
      final distance = _calculateDistance(lat, lng, space.location.latitude, space.location.longitude);
      return distance <= radiusKm;
    }).toList();
  }

  static List<ParkingSpace> searchParkingSpaces(String query, {ParkingType? type}) {
    return mockParkingSpaces.where((space) {
      final matchesQuery = space.name.toLowerCase().contains(query.toLowerCase()) ||
          space.address.toLowerCase().contains(query.toLowerCase()) ||
          space.city.toLowerCase().contains(query.toLowerCase());

      final matchesType = type == null || space.type == type;

      return matchesQuery && matchesType && space.status == ParkingStatus.available;
    }).toList();
  }

  static List<ParkingSpace> filterParkingSpaces({
    required double maxPrice,
    required List<String> features,
    required List<ParkingType> types,
    String? sortBy, // 'price_asc', 'price_desc', 'rating', 'distance'
  }) {
    var filtered = mockParkingSpaces.where((space) {
      final priceOk = space.hourlyRate <= maxPrice;
      final featuresOk = features.isEmpty || features.every((f) => space.features.contains(f));
      final typeOk = types.isEmpty || types.contains(space.type);
      final availableOk = space.status == ParkingStatus.available;

      return priceOk && featuresOk && typeOk && availableOk;
    }).toList();

    // Sort results
    if (sortBy != null) {
      switch (sortBy) {
        case 'price_asc':
          filtered.sort((a, b) => a.hourlyRate.compareTo(b.hourlyRate));
          break;
        case 'price_desc':
          filtered.sort((a, b) => b.hourlyRate.compareTo(a.hourlyRate));
          break;
        case 'rating':
          filtered.sort((a, b) => b.rating.compareTo(a.rating));
          break;
        case 'distance':
          // Sort by distance from a fixed point (San Francisco)
          const centerLat = 37.7749;
          const centerLng = -122.4194;
          filtered.sort((a, b) {
            final distA = _calculateDistance(centerLat, centerLng, a.location.latitude, a.location.longitude);
            final distB = _calculateDistance(centerLat, centerLng, b.location.latitude, b.location.longitude);
            return distA.compareTo(distB);
          });
          break;
      }
    }

    return filtered;
  }

  static List<Booking> getUserBookings(String userId) {
    return mockBookings.where((booking) => booking.userId == userId).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  static List<Booking> getActiveBookings(String userId) {
    return mockBookings.where((booking) =>
      booking.userId == userId && booking.status == BookingStatus.active).toList();
  }

  static List<Booking> getUpcomingBookings(String userId) {
    return mockBookings.where((booking) =>
      booking.userId == userId && booking.isUpcoming).toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }

  static Future<Booking> createBooking({
    required String userId,
    required ParkingSpace parkingSpace,
    required DateTime startTime,
    required DateTime endTime,
    String? vehiclePlate,
    String? notes,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    final duration = endTime.difference(startTime).inHours;
    final totalCost = parkingSpace.hourlyRate * duration;

    final newBooking = Booking(
      id: 'b${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      parkingSpace: parkingSpace,
      startTime: startTime,
      endTime: endTime,
      status: BookingStatus.confirmed,
      totalCost: totalCost,
      durationHours: duration,
      createdAt: DateTime.now(),
      vehiclePlate: vehiclePlate,
      notes: notes,
    );

    mockBookings.add(newBooking);
    return newBooking;
  }

  static Future<bool> cancelBooking(String bookingId) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    final booking = mockBookings.firstWhere((b) => b.id == bookingId);
    if (booking.canCancel) {
      final index = mockBookings.indexOf(booking);
      mockBookings[index] = booking.copyWith(status: BookingStatus.cancelled);
      return true;
    }
    return false;
  }

  // Simple distance calculation using Haversine formula approximation
  static double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const double earthRadius = 6371; // Earth's radius in kilometers
    final double dLat = (lat2 - lat1) * (3.14159 / 180);
    final double dLon = (lon2 - lon1) * (3.14159 / 180);
    final double a = (dLat / 2).sin() * (dLat / 2).sin() +
        lat1.cos() * lat2.cos() * (dLon / 2).sin() * (dLon / 2).sin();
    final double c = 2 * a.sqrt().atan2((1 - a).sqrt());
    return earthRadius * c;
  }
}

// Extension methods for math operations
extension MathExtension on double {
  double sin() => this; // Simplified for demo
  double cos() => this; // Simplified for demo
  double sqrt() => this; // Simplified for demo
  double atan2(double other) => 0.0; // Simplified for demo
}
