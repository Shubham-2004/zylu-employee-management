import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../models/employee.dart';

class ApiService {
  static const String _configuredBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
  );

  ApiService({Dio? dio, String? baseUrl})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: baseUrl ?? _defaultBaseUrl,
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 10),
              headers: const {'Accept': 'application/json'},
            ),
          );

  final Dio _dio;

  static String get _defaultBaseUrl {
    if (_configuredBaseUrl.isNotEmpty) {
      return _configuredBaseUrl;
    }

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8000/api';
    }

    // For iOS simulator/desktop use localhost. For real device, run with:
    // flutter run --dart-define=API_BASE_URL=http://10.115.148.229:8000/api
    return 'http://127.0.0.1:8000/api';
  }

  Future<List<Employee>> fetchEmployees() async {
    return _withDioErrors(() async {
      final response = await _dio.get<Object?>('employees');
      final data = _responseData(response.data);
      final employees = data['data'];
      if (employees is! List) {
        throw const FormatException('The employee list response is invalid.');
      }

      return Employee.fromJsonList(employees);
    });
  }

  Future<Employee> getEmployee(int id) async {
    return _withDioErrors(() async {
      final response = await _dio.get<Object?>('employees/$id');
      return Employee.fromJson(_responseData(response.data)['data']);
    });
  }

  Future<Employee> createEmployee(Map<String, dynamic> data) async {
    return _withDioErrors(() async {
      final response = await _dio.post<Object?>('employees', data: data);
      return Employee.fromJson(_responseData(response.data)['data']);
    });
  }

  Future<Employee> updateEmployee(int id, Map<String, dynamic> data) async {
    return _withDioErrors(() async {
      final response = await _dio.put<Object?>('employees/$id', data: data);
      return Employee.fromJson(_responseData(response.data)['data']);
    });
  }

  Future<void> deleteEmployee(int id) async {
    await _withDioErrors(() async {
      await _dio.delete<Object?>('employees/$id');
    });
  }

  Map<String, dynamic> _responseData(Object? value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    throw const FormatException('The server returned an invalid response.');
  }

  Future<T> _withDioErrors<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      final responseData = error.response?.data;
      final serverMessage = responseData is Map<String, dynamic>
          ? responseData['message']
          : null;
      final message = serverMessage is String && serverMessage.isNotEmpty
          ? serverMessage
          : switch (error.type) {
              DioExceptionType.connectionTimeout ||
              DioExceptionType.sendTimeout ||
              DioExceptionType.receiveTimeout =>
                'The request timed out. Please try again.',
              DioExceptionType.connectionError => 'Unable to connect to the server. Check your connection and API URL.',
              _ =>
                error.response?.statusCode == null
                    ? 'The request failed. Please try again.'
                    : 'The server returned an error (${error.response!.statusCode}).',
            };
      throw ApiException(message, statusCode: error.response?.statusCode);
    }
  }
}

class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}
