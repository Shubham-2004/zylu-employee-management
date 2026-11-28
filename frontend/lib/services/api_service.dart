import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/employee.dart';

class ApiService {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8000/api',
  );

  Future<List<Employee>> fetchEmployees() async {
    final response = await http.get(Uri.parse('$baseUrl/employees'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return Employee.fromJsonList(data['data'] as List<dynamic>);
    }

    throw Exception('Failed to load employees: ${response.statusCode}');
  }

  Future<Employee> getEmployee(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/employees/$id'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return Employee.fromJson(data['data'] as Map<String, dynamic>);
    }

    throw Exception('Failed to load employee: ${response.statusCode}');
  }

  Future<Employee> createEmployee(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/employees'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    if (response.statusCode == 201) {
      final result = jsonDecode(response.body) as Map<String, dynamic>;
      return Employee.fromJson(result['data'] as Map<String, dynamic>);
    }

    throw Exception('Failed to create employee: ${response.statusCode}');
  }

  Future<Employee> updateEmployee(int id, Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse('$baseUrl/employees/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    if (response.statusCode == 200) {
      final result = jsonDecode(response.body) as Map<String, dynamic>;
      return Employee.fromJson(result['data'] as Map<String, dynamic>);
    }

    throw Exception('Failed to update employee: ${response.statusCode}');
  }

  Future<void> deleteEmployee(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/employees/$id'));

    if (response.statusCode != 204) {
      throw Exception('Failed to delete employee: ${response.statusCode}');
    }
  }
}
