import 'package:lab3_pam/domain/entities/doctor_details.dart';
import 'package:lab3_pam/domain/repositories/medical_repository.dart';

class GetDoctorDetailsUseCase {
  final MedicalRepository repository;

  GetDoctorDetailsUseCase(this.repository);

  Future<DoctorDetails> call() async {
    return await repository.getDoctorDetails();
  }
}
