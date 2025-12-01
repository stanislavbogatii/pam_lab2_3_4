import 'package:lab3_pam/domain/entities/feed.dart';
import 'package:lab3_pam/domain/entities/doctor_details.dart';

abstract class MedicalRepository {
  Future<Feed> getFeed();
  Future<DoctorDetails> getDoctorDetails();
}
