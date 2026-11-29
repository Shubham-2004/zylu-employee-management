import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/employee.dart';
import '../services/api_service.dart';

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

final employeesProvider = FutureProvider<List<Employee>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  try {
    return await apiService.fetchEmployees();
  } catch (e) {
    // Fallback mock data for demo/screenshots when backend is unavailable
    final now = DateTime.now();
    return [
      Employee(
        id: 1,
        employeeCode: 'EMP001',
        name: 'John Smith',
        email: 'john.smith@company.com',
        designation: 'Senior Developer',
        joiningDate: DateTime(now.year - 7, now.month, now.day),
        isActive: true,
      ),
      Employee(
        id: 2,
        employeeCode: 'EMP002',
        name: 'Jane Doe',
        email: 'jane.doe@company.com',
        designation: 'Junior Developer',
        joiningDate: DateTime(now.year - 2, now.month, now.day),
        isActive: true,
      ),
      Employee(
        id: 3,
        employeeCode: 'EMP003',
        name: 'Bob Wilson',
        email: 'bob.wilson@company.com',
        designation: 'Team Lead',
        joiningDate: DateTime(now.year - 5, now.month, now.day),
        isActive: true,
      ),
      Employee(
        id: 4,
        employeeCode: 'EMP004',
        name: 'Alice Brown',
        email: 'alice.brown@company.com',
        designation: 'Project Manager',
        joiningDate: DateTime(now.year - 8, now.month, now.day),
        isActive: false,
      ),
      Employee(
        id: 5,
        employeeCode: 'EMP005',
        name: 'Charlie Lee',
        email: 'charlie.lee@company.com',
        designation: 'Intern',
        joiningDate: DateTime(now.year, now.month - 3, now.day),
        isActive: false,
      ),
      Employee(
        id: 6,
        employeeCode: 'EMP006',
        name: 'Sarah Connor',
        email: 'sarah.connor@company.com',
        designation: 'DevOps Engineer',
        joiningDate: DateTime(now.year - 6, now.month, now.day - 10),
        isActive: true,
      ),
    ];
  }
});
