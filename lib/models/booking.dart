import 'package:flutter/material.dart';
import 'parking_space.dart';

enum BookingStatus { pending, confirmed, active, completed, cancelled }

class Booking {
  final String id;
  final String userId;
  final ParkingSpace parkingSpace;
  final DateTime startTime;
  final DateTime endTime;
  final BookingStatus status;
  final double totalCost;
  final int durationHours;
  final DateTime createdAt;
  final String? vehiclePlate;
  final String? notes;

  const Booking({
    required this.id,
    required this.userId,
    required this.parkingSpace,
    required this.startTime,
    required this.endTime,
    this.status = BookingStatus.pending,
    required this.totalCost,
    required this.durationHours,
    required this.createdAt,
    this.vehiclePlate,
    this.notes,
  });

  bool get isActive => status == BookingStatus.active;
  bool get isCompleted => status == BookingStatus.completed;
  bool get isCancelled => status == BookingStatus.cancelled;
  bool get isUpcoming => startTime.isAfter(DateTime.now()) && status == BookingStatus.confirmed;
  bool get isPast => endTime.isBefore(DateTime.now()) && (isCompleted || isCancelled);
  bool get canCancel => status == BookingStatus.pending || status == BookingStatus.confirmed;

  String get formattedDate => '${startTime.day}/${startTime.month}/${startTime.year}';
  String get formattedTime => '${startTime.hour.toString().padLeft(2, '0')}:${startTime.minute.toString().padLeft(2, '0')} - ${endTime.hour.toString().padLeft(2, '0')}:${endTime.minute.toString().padLeft(2, '0')}';

  Color get statusColor {
    switch (status) {
      case BookingStatus.pending:
        return Colors.orange;
      case BookingStatus.confirmed:
        return Colors.blue;
      case BookingStatus.active:
        return Colors.green;
      case BookingStatus.completed:
        return Colors.grey;
      case BookingStatus.cancelled:
        return Colors.red;
    }
  }

  String get statusString {
    switch (status) {
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.confirmed:
        return 'Confirmed';
      case BookingStatus.active:
        return 'Active';
      case BookingStatus.completed:
        return 'Completed';
      case BookingStatus.cancelled:
        return 'Cancelled';
    }
  }

  Booking copyWith({
    String? id,
    String? userId,
    ParkingSpace? parkingSpace,
    DateTime? startTime,
    DateTime? endTime,
    BookingStatus? status,
    double? totalCost,
    int? durationHours,
    DateTime? createdAt,
    String? vehiclePlate,
    String? notes,
  }) {
    return Booking(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      parkingSpace: parkingSpace ?? this.parkingSpace,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      status: status ?? this.status,
      totalCost: totalCost ?? this.totalCost,
      durationHours: durationHours ?? this.durationHours,
      createdAt: createdAt ?? this.createdAt,
      vehiclePlate: vehiclePlate ?? this.vehiclePlate,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'parkingSpaceId': parkingSpace.id,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'status': status.index,
      'totalCost': totalCost,
      'durationHours': durationHours,
      'createdAt': createdAt.toIso8601String(),
      'vehiclePlate': vehiclePlate,
      'notes': notes,
    };
  }

  factory Booking.fromJson(Map<String, dynamic> json, List<ParkingSpace> parkingSpaces) {
    final parkingSpace = parkingSpaces.firstWhere((p) => p.id == json['parkingSpaceId']);

    return Booking(
      id: json['id'],
      userId: json['userId'],
      parkingSpace: parkingSpace,
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      status: BookingStatus.values[json['status']],
      totalCost: json['totalCost'],
      durationHours: json['durationHours'],
      createdAt: DateTime.parse(json['createdAt']),
      vehiclePlate: json['vehiclePlate'],
      notes: json['notes'],
    );
  }
}

// Mock bookings data
final List<Booking> mockBookings = [
  Booking(
    id: 'b1',
    userId: 'user1',
    parkingSpace: mockParkingSpaces[0],
    startTime: DateTime.now().add(const Duration(hours: 2)),
    endTime: DateTime.now().add(const Duration(hours: 5)),
    status: BookingStatus.confirmed,
    totalCost: 10.5,
    durationHours: 3,
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
    vehiclePlate: 'ABC-123',
  ),
  Booking(
    id: 'b2',
    userId: 'user1',
    parkingSpace: mockParkingSpaces[1],
    startTime: DateTime.now().subtract(const Duration(hours: 3)),
    endTime: DateTime.now().add(const Duration(hours: 1)),
    status: BookingStatus.active,
    totalCost: 8.25,
    durationHours: 4,
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
    vehiclePlate: 'XYZ-789',
  ),
  Booking(
    id: 'b3',
    userId: 'user1',
    parkingSpace: mockParkingSpaces[2],
    startTime: DateTime.now().subtract(const Duration(days: 7)),
    endTime: DateTime.now().subtract(const Duration(days: 7, hours: 3)),
    status: BookingStatus.completed,
    totalCost: 12.75,
    durationHours: 3,
    createdAt: DateTime.now().subtract(const Duration(days: 14)),
    vehiclePlate: 'DEF-456',
  ),
  Booking(
    id: 'b4',
    userId: 'user1',
    parkingSpace: mockParkingSpaces[0],
    startTime: DateTime.now().subtract(const Duration(days: 3)),
    endTime: DateTime.now().subtract(const Duration(days: 3, hours: 2)),
    status: BookingStatus.completed,
    totalCost: 15.00,
    durationHours: 2,
    createdAt: DateTime.now().subtract(const Duration(days: 10)),
    vehiclePlate: 'GHI-789',
  ),
  Booking(
    id: 'b5',
    userId: 'user1',
    parkingSpace: mockParkingSpaces[1],
    startTime: DateTime.now().subtract(const Duration(days: 5)),
    endTime: DateTime.now().subtract(const Duration(days: 5, hours: 4)),
    status: BookingStatus.cancelled,
    totalCost: 0.0,
    durationHours: 4,
    createdAt: DateTime.now().subtract(const Duration(days: 12)),
    vehiclePlate: 'JKL-012',
  ),
  Booking(
    id: 'b6',
    userId: 'user1',
    parkingSpace: mockParkingSpaces[2],
    startTime: DateTime.now().subtract(const Duration(days: 10)),
    endTime: DateTime.now().subtract(const Duration(days: 10, hours: 1)),
    status: BookingStatus.completed,
    totalCost: 7.50,
    durationHours: 1,
    createdAt: DateTime.now().subtract(const Duration(days: 20)),
    vehiclePlate: 'MNO-345',
  ),
  Booking(
    id: 'b7',
    userId: 'user1',
    parkingSpace: mockParkingSpaces[0],
    startTime: DateTime.now().subtract(const Duration(days: 2)),
    endTime: DateTime.now().subtract(const Duration(days: 2, hours: 3)),
    status: BookingStatus.cancelled,
    totalCost: 0.0,
    durationHours: 3,
    createdAt: DateTime.now().subtract(const Duration(days: 8)),
    vehiclePlate: null,
  ),
  Booking(
    id: 'b8',
    userId: 'user1',
    parkingSpace: mockParkingSpaces[1],
    startTime: DateTime.now().subtract(const Duration(days: 14)),
    endTime: DateTime.now().subtract(const Duration(days: 14, hours: 2)),
    status: BookingStatus.completed,
    totalCost: 20.00,
    durationHours: 2,
    createdAt: DateTime.now().subtract(const Duration(days: 21)),
    vehiclePlate: 'JKL-123',
  ),
  Booking(
    id: 'b9',
    userId: 'user1',
    parkingSpace: mockParkingSpaces[2],
    startTime: DateTime.now().subtract(const Duration(days: 30)),
    endTime: DateTime.now().subtract(const Duration(days: 30, hours: 4)),
    status: BookingStatus.completed,
    totalCost: 28.00,
    durationHours: 4,
    createdAt: DateTime.now().subtract(const Duration(days: 35)),
    vehiclePlate: 'MNO-789',
  ),
  Booking(
    id: 'b10',
    userId: 'user1',
    parkingSpace: mockParkingSpaces[0],
    startTime: DateTime.now().subtract(const Duration(days: 45)),
    endTime: DateTime.now().subtract(const Duration(days: 45, hours: 1)),
    status: BookingStatus.cancelled,
    totalCost: 0.0,
    durationHours: 1,
    createdAt: DateTime.now().subtract(const Duration(days: 50)),
    vehiclePlate: 'PQR-456',
  ),
];
