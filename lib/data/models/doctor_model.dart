import 'package:lab3_pam/domain/entities/doctor.dart';

class DoctorModel extends Doctor {
  const DoctorModel({
    required super.id,
    required super.name,
    required super.speciality,
    required super.qualification,
    required super.profileImage,
    required super.rating,
    required super.reviewsCount,
    required super.yearsOfExperience,
    required super.patientsTreated,
    required super.isFavorite,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'] as int,
      name: json['name'] as String,
      speciality: json['speciality'] as String,
      qualification: json['qualification'] as String,
      profileImage: json['profile_image'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewsCount: json['reviews_count'] as int,
      yearsOfExperience: json['years_of_experience'] as int,
      patientsTreated: json['patients_treated'] as int,
      isFavorite: json['is_favorite'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'speciality': speciality,
      'qualification': qualification,
      'profile_image': profileImage,
      'rating': rating,
      'reviews_count': reviewsCount,
      'years_of_experience': yearsOfExperience,
      'patients_treated': patientsTreated,
      'is_favorite': isFavorite,
    };
  }
}
