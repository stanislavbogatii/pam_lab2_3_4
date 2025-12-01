import 'package:equatable/equatable.dart';

class Hospital extends Equatable {
  final String name;
  final String location;
  final String? waitTime;

  const Hospital({
    required this.name,
    required this.location,
    this.waitTime,
  });

  @override
  List<Object?> get props => [name, location, waitTime];
}
