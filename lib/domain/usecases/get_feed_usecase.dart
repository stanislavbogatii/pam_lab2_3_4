import 'package:lab3_pam/domain/entities/feed.dart';
import 'package:lab3_pam/domain/repositories/medical_repository.dart';

class GetFeedUseCase {
  final MedicalRepository repository;

  GetFeedUseCase(this.repository);

  Future<Feed> call() async {
    return await repository.getFeed();
  }
}
