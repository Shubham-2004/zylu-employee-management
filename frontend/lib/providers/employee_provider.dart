import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/employee.dart';
import '../services/api_service.dart';

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

final employeesProvider = FutureProvider<List<Employee>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  return apiService.fetchEmployees();
});
