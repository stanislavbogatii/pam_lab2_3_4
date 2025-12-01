import 'package:lab3_pam/domain/entities/doctor_details.dart';
import 'package:lab3_pam/data/models/doctor_model.dart';
import 'package:lab3_pam/data/models/appointment_model.dart';

class DoctorDetailsModel extends DoctorDetails {
  const DoctorDetailsModel({
    required super.doctor,
    required super.appointment,
  });

  factory DoctorDetailsModel.fromJson(Map<String, dynamic> json) {
    return DoctorDetailsModel(
      doctor: DoctorModel.fromJson(json['doctor'] as Map<String, dynamic>),
      appointment: AppointmentModel.fromJson(json['appointment'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'doctor': (doctor as DoctorModel).toJson(),
      'appointment': (appointment as AppointmentModel).toJson(),
    };
  }
}
