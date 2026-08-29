
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService({ required Dio dio,}) : _dio = dio;

  final String baseUrl =
      'https://6a8b6a2b55d899aede9bba13.mockapi.io';

  Future<dynamic> get({
    required String endPoint,
  }) async {
    final response = await _dio.get(
      '$baseUrl$endPoint',
    );

    return response.data;
  }
}