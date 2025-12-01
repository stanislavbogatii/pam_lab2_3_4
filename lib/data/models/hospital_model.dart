import 'package:lab3_pam/domain/entities/hospital.dart';

class HospitalModel extends Hospital {
  const HospitalModel({
    required super.name,
    required super.location,
    super.waitTime,
  });

  factory HospitalModel.fromJson(Map<String, dynamic> json) {
    return HospitalModel(
      name: json['name'] as String,
      location: json['location'] as String,
      waitTime: json['wait_time'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'location': location,
      if (waitTime != null) 'wait_time': waitTime,
    };
  }
}
