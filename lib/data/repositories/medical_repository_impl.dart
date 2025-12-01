import 'package:lab3_pam/domain/entities/feed.dart';
import 'package:lab3_pam/domain/entities/doctor_details.dart';
import 'package:lab3_pam/domain/repositories/medical_repository.dart';
import 'package:lab3_pam/data/datasources/medical_remote_datasource.dart';

class MedicalRepositoryImpl implements MedicalRepository {
  final MedicalRemoteDataSource remoteDataSource;

  MedicalRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Feed> getFeed() async {
    try {
      final feedModel = await remoteDataSource.getFeed();
      return feedModel;
    } catch (e) {
      throw Exception('Repository error: $e');
    }
  }

  @override
  Future<DoctorDetails> getDoctorDetails() async {
    try {
      final doctorDetailsModel = await remoteDataSource.getDoctorDetails();
      return doctorDetailsModel;
    } catch (e) {
      throw Exception('Repository error: $e');
    }
  }
}
