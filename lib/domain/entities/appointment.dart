import 'package:equatable/equatable.dart';
import 'hospital.dart';

class Appointment extends Equatable {
  final String type;
  final int fee;
  final String currency;
  final Hospital hospital;
  final List<Hospital>? moreClinics;

  const Appointment({
    required this.type,
    required this.fee,
    required this.currency,
    required this.hospital,
    this.moreClinics,
  });

  @override
  List<Object?> get props => [type, fee, currency, hospital, moreClinics];
}
