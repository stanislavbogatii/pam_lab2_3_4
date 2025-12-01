import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:lab3_pam/data/datasources/medical_remote_datasource.dart';
import 'package:lab3_pam/data/repositories/medical_repository_impl.dart';
import 'package:lab3_pam/domain/repositories/medical_repository.dart';
import 'package:lab3_pam/domain/usecases/get_feed_usecase.dart';
import 'package:lab3_pam/domain/usecases/get_doctor_details_usecase.dart';
import 'package:lab3_pam/presentation/bloc/feed_bloc.dart';
import 'package:lab3_pam/presentation/bloc/doctor_details_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // BLoCs
  sl.registerFactory(
    () => FeedBloc(getFeedUseCase: sl()),
  );
  sl.registerFactory(
    () => DoctorDetailsBloc(getDoctorDetailsUseCase: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetFeedUseCase(sl()));
  sl.registerLazySingleton(() => GetDoctorDetailsUseCase(sl()));

  // Repository
  sl.registerLazySingleton<MedicalRepository>(
    () => MedicalRepositoryImpl(remoteDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<MedicalRemoteDataSource>(
    () => MedicalRemoteDataSourceImpl(client: sl()),
  );

  // External
  sl.registerLazySingleton(() => http.Client());
}
