import 'package:lab3_pam/domain/entities/appointment.dart';
import 'package:lab3_pam/data/models/hospital_model.dart';

class AppointmentModel extends Appointment {
  const AppointmentModel({
    required super.type,
    required super.fee,
    required super.currency,
    required super.hospital,
    super.moreClinics,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    final hospitalJson = json['hospital'] as Map<String, dynamic>;
    final moreClinicsJson = hospitalJson['more_clinics'] as List<dynamic>?;

    return AppointmentModel(
      type: json['type'] as String,
      fee: json['fee'] as int,
      currency: json['currency'] as String,
      hospital: HospitalModel.fromJson(hospitalJson),
      moreClinics: moreClinicsJson
          ?.map((clinic) => HospitalModel.fromJson(clinic as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'fee': fee,
      'currency': currency,
      'hospital': {
        ...(hospital as HospitalModel).toJson(),
        if (moreClinics != null)
          'more_clinics': moreClinics!.map((clinic) => (clinic as HospitalModel).toJson()).toList(),
      },
    };
  }
}
