import 'package:equatable/equatable.dart';

class Doctor extends Equatable {
  final int id;
  final String name;
  final String speciality;
  final String qualification;
  final String profileImage;
  final double rating;
  final int reviewsCount;
  final int yearsOfExperience;
  final int patientsTreated;
  final bool isFavorite;

  const Doctor({
    required this.id,
    required this.name,
    required this.speciality,
    required this.qualification,
    required this.profileImage,
    required this.rating,
    required this.reviewsCount,
    required this.yearsOfExperience,
    required this.patientsTreated,
    required this.isFavorite,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        speciality,
        qualification,
        profileImage,
        rating,
        reviewsCount,
        yearsOfExperience,
        patientsTreated,
        isFavorite,
      ];
}
