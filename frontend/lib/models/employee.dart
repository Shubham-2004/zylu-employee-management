class Employee {
  final int id;
  final String employeeCode;
  final String name;
  final String email;
  final String designation;
  final DateTime joiningDate;
  final bool isActive;

  Employee({
    required this.id,
    required this.employeeCode,
    required this.name,
    required this.email,
    required this.designation,
    required this.joiningDate,
    required this.isActive,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: _parseId(json['id']),
      employeeCode: json['employee_code'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      designation: json['designation'] as String,
      joiningDate: _parseJoiningDate(json['joining_date']),
      isActive: _parseActiveStatus(json['is_active']),
    );
  }

  static List<Employee> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) {
          if (json is! Map<String, dynamic>) {
            throw const FormatException('An employee record is invalid.');
          }
          return Employee.fromJson(json);
        })
        .toList(growable: false);
  }

  int completedYearsAt(DateTime referenceDate) {
    if (referenceDate.isBefore(joiningDate)) {
      return 0;
    }

    final years = referenceDate.year - joiningDate.year;
    final anniversary = DateTime(
      referenceDate.year,
      joiningDate.month,
      joiningDate.day,
    );
    final completedYears = referenceDate.isBefore(anniversary)
        ? years - 1
        : years;
    return completedYears.clamp(0, years);
  }

  int get completedYears => completedYearsAt(DateTime.now());

  bool isEligibleAt(DateTime referenceDate) =>
      isActive && completedYearsAt(referenceDate) > 5;

  bool get isEligible => isEligibleAt(DateTime.now());
}

int _parseId(Object? value) {
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  throw const FormatException('The employee ID is invalid.');
}

DateTime _parseJoiningDate(Object? value) {
  if (value is! String || value.length < 10) {
    throw const FormatException('The employee joining date is invalid.');
  }

  final datePart = value.substring(0, 10);
  final date = DateTime.tryParse(datePart);
  if (date == null || date.toIso8601String().substring(0, 10) != datePart) {
    throw const FormatException('The employee joining date is invalid.');
  }
  return date;
}

bool _parseActiveStatus(Object? value) {
  if (value is bool) {
    return value;
  }
  if (value == 1 || value == '1' || value == 'true') {
    return true;
  }
  if (value == 0 || value == '0' || value == 'false') {
    return false;
  }
  throw const FormatException('The employee status is invalid.');
}
