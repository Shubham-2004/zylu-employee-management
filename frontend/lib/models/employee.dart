class Employee {
  final int id;
  final String employeeCode;
  final String name;
  final String email;
  final String designation;
  final DateTime joiningDate;
  final bool isActive;
  final int completedYears;
  final bool isEligible;

  Employee({
    required this.id,
    required this.employeeCode,
    required this.name,
    required this.email,
    required this.designation,
    required this.joiningDate,
    required this.isActive,
    required this.completedYears,
    required this.isEligible,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'] as int,
      employeeCode: json['employee_code'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      designation: json['designation'] as String,
      joiningDate: DateTime.parse(json['joining_date'] as String),
      isActive: json['is_active'] as bool,
      completedYears: json['completed_years'] as int,
      isEligible: json['is_eligible'] as bool,
    );
  }

  static List<Employee> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => Employee.fromJson(json)).toList();
  }
}
