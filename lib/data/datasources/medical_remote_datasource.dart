import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lab3_pam/data/models/feed_model.dart';
import 'package:lab3_pam/data/models/doctor_details_model.dart';

abstract class MedicalRemoteDataSource {
  Future<FeedModel> getFeed();
  Future<DoctorDetailsModel> getDoctorDetails();
}

class MedicalRemoteDataSourceImpl implements MedicalRemoteDataSource {
  final http.Client client;
  static const String baseUrl = 'https://test-api-jlbn.onrender.com/v5';

  MedicalRemoteDataSourceImpl({required this.client});

  @override
  Future<FeedModel> getFeed() async {
    final response = await client.get(
      Uri.parse('$baseUrl/feed'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body) as Map<String, dynamic>;
      return FeedModel.fromJson(jsonData);
    } else {
      throw Exception('Failed to load feed. Status code: ${response.statusCode}');
    }
  }

  @override
  Future<DoctorDetailsModel> getDoctorDetails() async {
    final response = await client.get(
      Uri.parse('$baseUrl/feed/details'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body) as Map<String, dynamic>;
      return DoctorDetailsModel.fromJson(jsonData);
    } else {
      throw Exception('Failed to load doctor details. Status code: ${response.statusCode}');
    }
  }
}
