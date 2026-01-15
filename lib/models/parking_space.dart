import 'package:flutter/material.dart';

enum ParkingType { indoor, outdoor, covered, garage }

enum ParkingStatus { available, reserved, occupied, maintenance }

class Location {
  final double latitude;
  final double longitude;

  const Location({
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {
      'lat': latitude,
      'lng': longitude,
    };
  }
}

class ParkingSpace {
  final String id;
  final String name;
  final String address;
  final String city;
  final Location location;
  final ParkingType type;
  final ParkingStatus status;
  final double hourlyRate;
  final int totalSpots;
  final int availableSpots;
  final List<String> features; // ['EV Charging', 'CCTV', 'Valet', 'Security']
  final String? imageUrl;
  final double rating; // 1-5
  final int reviewCount;
  final bool isFavorite;

  const ParkingSpace({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.location,
    required this.type,
    required this.status,
    required this.hourlyRate,
    required this.totalSpots,
    required this.availableSpots,
    this.features = const [],
    this.imageUrl,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.isFavorite = false,
  });

  String get shortAddress => '${address.split(',')[0]}, $city';

  String get typeString {
    switch (type) {
      case ParkingType.indoor:
        return 'Indoor';
      case ParkingType.outdoor:
        return 'Outdoor';
      case ParkingType.covered:
        return 'Covered';
      case ParkingType.garage:
        return 'Garage';
    }
  }

  String get statusString {
    switch (status) {
      case ParkingStatus.available:
        return 'Available';
      case ParkingStatus.reserved:
        return 'Reserved';
      case ParkingStatus.occupied:
        return 'Occupied';
      case ParkingStatus.maintenance:
        return 'Maintenance';
    }
  }

  Color get statusColor {
    switch (status) {
      case ParkingStatus.available:
        return Colors.green;
      case ParkingStatus.reserved:
        return Colors.orange;
      case ParkingStatus.occupied:
        return Colors.red;
      case ParkingStatus.maintenance:
        return Colors.grey;
    }
  }

  ParkingSpace copyWith({
    String? id,
    String? name,
    String? address,
    String? city,
    Location? location,
    ParkingType? type,
    ParkingStatus? status,
    double? hourlyRate,
    int? totalSpots,
    int? availableSpots,
    List<String>? features,
    String? imageUrl,
    double? rating,
    int? reviewCount,
    bool? isFavorite,
  }) {
    return ParkingSpace(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      city: city ?? this.city,
      location: location ?? this.location,
      type: type ?? this.type,
      status: status ?? this.status,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      totalSpots: totalSpots ?? this.totalSpots,
      availableSpots: availableSpots ?? this.availableSpots,
      features: features ?? this.features,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'city': city,
      'location': {'lat': location.latitude, 'lng': location.longitude},
      'type': type.index,
      'status': status.index,
      'hourlyRate': hourlyRate,
      'totalSpots': totalSpots,
      'availableSpots': availableSpots,
      'features': features,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'isFavorite': isFavorite,
    };
  }

  factory ParkingSpace.fromJson(Map<String, dynamic> json) {
    return ParkingSpace(
      id: json['id'],
      name: json['name'],
      address: json['address'],
      city: json['city'],
      location: Location(
        latitude: json['location']['lat'],
        longitude: json['location']['lng'],
      ),
      type: ParkingType.values[json['type']],
      status: ParkingStatus.values[json['status']],
      hourlyRate: json['hourlyRate'],
      totalSpots: json['totalSpots'],
      availableSpots: json['availableSpots'],
      features: List<String>.from(json['features']),
      imageUrl: json['imageUrl'],
      rating: json['rating'],
      reviewCount: json['reviewCount'],
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}

// Mock data for development
final List<ParkingSpace> mockParkingSpaces = [
  ParkingSpace(
    id: '1',
    name: 'Central Parking Mall',
    address: '123 Main Street',
    city: 'Downtown',
    location: const Location(latitude: 37.7749, longitude: -122.4194),
    type: ParkingType.garage,
    status: ParkingStatus.available,
    hourlyRate: 3.50,
    totalSpots: 200,
    availableSpots: 45,
    features: ['CCTV', 'Security', 'Valet'],
    imageUrl: 'assets/images/parking_1.jpg',
    rating: 4.5,
    reviewCount: 128,
  ),
  ParkingSpace(
    id: '2',
    name: 'Airport Terminal Parking',
    address: '456 Airport Blvd',
    city: 'Airport District',
    location: const Location(latitude: 37.7649, longitude: -122.4194),
    type: ParkingType.outdoor,
    status: ParkingStatus.available,
    hourlyRate: 2.75,
    totalSpots: 500,
    availableSpots: 123,
    features: ['CCTV', 'EV Charging'],
    imageUrl: 'assets/images/parking_2.jpg',
    rating: 4.2,
    reviewCount: 89,
  ),
  ParkingSpace(
    id: '3',
    name: 'Hospital Emergency Lots',
    address: '789 Health Ave',
    city: 'Medical Center',
    location: const Location(latitude: 37.7849, longitude: -122.4294),
    type: ParkingType.indoor,
    status: ParkingStatus.available,
    hourlyRate: 4.25,
    totalSpots: 150,
    availableSpots: 23,
    features: ['Security', 'Valet', 'EV Charging', 'CCTV'],
    imageUrl: 'assets/images/parking_3.jpg',
    rating: 4.8,
    reviewCount: 203,
  ),
  ParkingSpace(
    id: '4',
    name: 'Stadium Parking North',
    address: '321 Sports Drive',
    city: 'Sports Complex',
    location: const Location(latitude: 37.7949, longitude: -122.4094),
    type: ParkingType.covered,
    status: ParkingStatus.reserved,
    hourlyRate: 5.00,
    totalSpots: 300,
    availableSpots: 5,
    features: ['EV Charging', 'CCTV', 'Security'],
    imageUrl: 'assets/images/parking_4.jpg',
    rating: 4.3,
    reviewCount: 167,
  ),
];
