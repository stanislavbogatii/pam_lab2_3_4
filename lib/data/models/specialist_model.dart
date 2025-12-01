import 'package:lab3_pam/domain/entities/specialist.dart';

class SpecialistModel extends Specialist {
  const SpecialistModel({
    required super.id,
    required super.name,
    required super.speciality,
    required super.rating,
    required super.available,
    required super.image,
  });

  factory SpecialistModel.fromJson(Map<String, dynamic> json) {
    return SpecialistModel(
      id: json['id'] as int,
      name: json['name'] as String,
      speciality: json['speciality'] as String,
      rating: (json['rating'] as num).toDouble(),
      available: json['available'] as bool,
      image: json['image'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'speciality': speciality,
      'rating': rating,
      'available': available,
      'image': image,
    };
  }
}
