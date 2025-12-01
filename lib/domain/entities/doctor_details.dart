import 'package:equatable/equatable.dart';
import 'doctor.dart';
import 'appointment.dart';

class DoctorDetails extends Equatable {
  final Doctor doctor;
  final Appointment appointment;

  const DoctorDetails({
    required this.doctor,
    required this.appointment,
  });

  @override
  List<Object?> get props => [doctor, appointment];
}
