import 'package:lab3_pam/domain/entities/speciality.dart';

class SpecialityModel extends Speciality {
  const SpecialityModel({
    required super.id,
    required super.name,
    required super.icon,
  });

  factory SpecialityModel.fromJson(Map<String, dynamic> json) {
    return SpecialityModel(
      id: json['id'] as int,
      name: json['name'] as String,
      icon: json['icon'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
    };
  }
}
