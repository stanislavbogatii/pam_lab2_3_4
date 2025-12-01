import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lab3_pam/domain/entities/doctor_details.dart';
import 'package:lab3_pam/domain/usecases/get_doctor_details_usecase.dart';

// States
abstract class DoctorDetailsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DoctorDetailsInitial extends DoctorDetailsState {}

class DoctorDetailsLoading extends DoctorDetailsState {}

class DoctorDetailsLoaded extends DoctorDetailsState {
  final DoctorDetails doctorDetails;

  DoctorDetailsLoaded(this.doctorDetails);

  @override
  List<Object?> get props => [doctorDetails];
}

class DoctorDetailsError extends DoctorDetailsState {
  final String message;

  DoctorDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}

// Events
abstract class DoctorDetailsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadDoctorDetails extends DoctorDetailsEvent {}

// BLoC
class DoctorDetailsBloc extends Bloc<DoctorDetailsEvent, DoctorDetailsState> {
  final GetDoctorDetailsUseCase getDoctorDetailsUseCase;

  DoctorDetailsBloc({required this.getDoctorDetailsUseCase}) : super(DoctorDetailsInitial()) {
    on<LoadDoctorDetails>(_onLoadDoctorDetails);
  }

  Future<void> _onLoadDoctorDetails(LoadDoctorDetails event, Emitter<DoctorDetailsState> emit) async {
    emit(DoctorDetailsLoading());
    try {
      final doctorDetails = await getDoctorDetailsUseCase();
      emit(DoctorDetailsLoaded(doctorDetails));
    } catch (e) {
      emit(DoctorDetailsError(e.toString()));
    }
  }
}
