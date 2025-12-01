import 'package:lab3_pam/domain/entities/action_item.dart';

class ActionItemModel extends ActionItem {
  const ActionItemModel({
    required super.title,
    required super.image,
  });

  factory ActionItemModel.fromJson(Map<String, dynamic> json) {
    return ActionItemModel(
      title: json['title'] as String,
      image: json['image'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'image': image,
    };
  }
}
