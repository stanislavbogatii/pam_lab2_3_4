import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lab3_pam/domain/entities/feed.dart';
import 'package:lab3_pam/domain/usecases/get_feed_usecase.dart';

// States
abstract class FeedState extends Equatable {
  @override
  List<Object?> get props => [];
}

class FeedInitial extends FeedState {}

class FeedLoading extends FeedState {}

class FeedLoaded extends FeedState {
  final Feed feed;

  FeedLoaded(this.feed);

  @override
  List<Object?> get props => [feed];
}

class FeedError extends FeedState {
  final String message;

  FeedError(this.message);

  @override
  List<Object?> get props => [message];
}

// Events
abstract class FeedEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadFeed extends FeedEvent {}

// BLoC
class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final GetFeedUseCase getFeedUseCase;

  FeedBloc({required this.getFeedUseCase}) : super(FeedInitial()) {
    on<LoadFeed>(_onLoadFeed);
  }

  Future<void> _onLoadFeed(LoadFeed event, Emitter<FeedState> emit) async {
    emit(FeedLoading());
    try {
      final feed = await getFeedUseCase();
      emit(FeedLoaded(feed));
    } catch (e) {
      emit(FeedError(e.toString()));
    }
  }
}
