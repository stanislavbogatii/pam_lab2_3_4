import 'package:lab3_pam/domain/entities/feed.dart';
import 'package:lab3_pam/data/models/user_model.dart';
import 'package:lab3_pam/data/models/action_item_model.dart';
import 'package:lab3_pam/data/models/speciality_model.dart';
import 'package:lab3_pam/data/models/specialist_model.dart';

class FeedModel extends Feed {
  const FeedModel({
    required super.user,
    required super.actions,
    required super.specialities,
    required super.specialists,
  });

  factory FeedModel.fromJson(Map<String, dynamic> json) {
    return FeedModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      actions: (json['actions'] as List<dynamic>)
          .map((action) => ActionItemModel.fromJson(action as Map<String, dynamic>))
          .toList(),
      specialities: (json['specialities'] as List<dynamic>)
          .map((speciality) => SpecialityModel.fromJson(speciality as Map<String, dynamic>))
          .toList(),
      specialists: (json['specialists'] as List<dynamic>)
          .map((specialist) => SpecialistModel.fromJson(specialist as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': (user as UserModel).toJson(),
      'actions': actions.map((action) => (action as ActionItemModel).toJson()).toList(),
      'specialities': specialities.map((speciality) => (speciality as SpecialityModel).toJson()).toList(),
      'specialists': specialists.map((specialist) => (specialist as SpecialistModel).toJson()).toList(),
    };
  }
}
