import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:employee_management/models/employee.dart';
import 'package:employee_management/widgets/employee_card.dart';

void main() {
  group('Employee', () {
    test('parses from JSON correctly', () {
      final json = {
        'id': 1,
        'employee_code': 'EMP001',
        'name': 'John Smith',
        'email': 'john@example.com',
        'designation': 'Developer',
        'joining_date': '2019-01-15T00:00:00.000000Z',
        'is_active': true,
      };

      final employee = Employee.fromJson(json);

      expect(employee.id, 1);
      expect(employee.employeeCode, 'EMP001');
      expect(employee.name, 'John Smith');
      expect(employee.email, 'john@example.com');
      expect(employee.designation, 'Developer');
      expect(employee.isActive, true);
      expect(employee.joiningDate, DateTime(2019, 1, 15));
    });

    test('parses list from JSON correctly', () {
      final jsonList = [
        {
          'id': 1,
          'employee_code': 'EMP001',
          'name': 'John',
          'email': 'john@test.com',
          'designation': 'Dev',
          'joining_date': '2019-01-01T00:00:00.000000Z',
          'is_active': true,
        },
        {
          'id': 2,
          'employee_code': 'EMP002',
          'name': 'Jane',
          'email': 'jane@test.com',
          'designation': 'Dev',
          'joining_date': '2023-01-01T00:00:00.000000Z',
          'is_active': 0,
        },
      ];

      final employees = Employee.fromJsonList(jsonList);

      expect(employees.length, 2);
      expect(employees[0].name, 'John');
      expect(employees[1].name, 'Jane');
      expect(employees[1].isActive, isFalse);
    });

    test('calculates completed years using the service anniversary', () {
      final employee = Employee(
        id: 1,
        employeeCode: 'EMP001',
        name: 'John Smith',
        email: 'john@example.com',
        designation: 'Developer',
        joiningDate: DateTime(2020, 6, 15),
        isActive: true,
      );

      expect(employee.completedYearsAt(DateTime(2025, 6, 14)), 4);
      expect(employee.completedYearsAt(DateTime(2025, 6, 15)), 5);
      expect(employee.isEligibleAt(DateTime(2025, 6, 15)), isFalse);
      expect(employee.completedYearsAt(DateTime(2025, 6, 16)), 5);
      expect(employee.completedYearsAt(DateTime(2026, 6, 15)), 6);
      expect(employee.isEligibleAt(DateTime(2026, 6, 15)), isTrue);
    });

    test('does not mark an inactive long-service employee eligible', () {
      final employee = Employee(
        id: 1,
        employeeCode: 'EMP001',
        name: 'John Smith',
        email: 'john@example.com',
        designation: 'Developer',
        joiningDate: DateTime(2010, 1, 1),
        isActive: false,
      );

      expect(employee.isEligibleAt(DateTime(2026, 1, 1)), isFalse);
    });

    test('does not count service before the joining date', () {
      final employee = Employee(
        id: 1,
        employeeCode: 'EMP001',
        name: 'John Smith',
        email: 'john@example.com',
        designation: 'Developer',
        joiningDate: DateTime(2027, 1, 1),
        isActive: true,
      );

      expect(employee.completedYearsAt(DateTime(2026, 1, 1)), 0);
    });
  });

  group('EmployeeCard', () {
    Widget buildCard(Employee employee) {
      return MaterialApp(
        home: Scaffold(body: EmployeeCard(employee: employee)),
      );
    }

    testWidgets('shows employee details', (WidgetTester tester) async {
      final employee = Employee(
        id: 1,
        employeeCode: 'EMP001',
        name: 'John Smith',
        email: 'john@example.com',
        designation: 'Developer',
        joiningDate: DateTime(2019, 1, 15),
        isActive: true,
      );

      await tester.pumpWidget(buildCard(employee));

      expect(find.text('John Smith'), findsOneWidget);
      expect(find.text('EMP001'), findsOneWidget);
      expect(find.text('john@example.com'), findsOneWidget);
      expect(find.text('Developer'), findsOneWidget);
      expect(find.text('7 years'), findsOneWidget);
      expect(find.text('Active'), findsOneWidget);
    });

    testWidgets('shows inactive status for inactive employee', (
      WidgetTester tester,
    ) async {
      final employee = Employee(
        id: 2,
        employeeCode: 'EMP002',
        name: 'Jane Doe',
        email: 'jane@example.com',
        designation: 'Manager',
        joiningDate: DateTime(2020, 6, 1),
        isActive: false,
      );

      await tester.pumpWidget(buildCard(employee));

      expect(find.text('Inactive'), findsOneWidget);
      expect(find.text('Active'), findsNothing);
    });

    testWidgets('has green border for eligible employee', (
      WidgetTester tester,
    ) async {
      final eligibleEmployee = Employee(
        id: 1,
        employeeCode: 'EMP001',
        name: 'Eligible',
        email: 'eligible@test.com',
        designation: 'Dev',
        joiningDate: DateTime(2018, 1, 1),
        isActive: true,
      );

      await tester.pumpWidget(buildCard(eligibleEmployee));

      final card = tester.widget<Card>(find.byType(Card));
      final shape = card.shape! as RoundedRectangleBorder;
      expect(shape.side.width, 3);
      expect(shape.side.color, Colors.green.shade700);
    });

    testWidgets('has no border for non-eligible employee', (
      WidgetTester tester,
    ) async {
      final nonEligibleEmployee = Employee(
        id: 2,
        employeeCode: 'EMP002',
        name: 'Not Eligible',
        email: 'not@test.com',
        designation: 'Dev',
        joiningDate: DateTime(2023, 1, 1),
        isActive: true,
      );

      await tester.pumpWidget(buildCard(nonEligibleEmployee));

      final card = tester.widget<Card>(find.byType(Card));
      final shape = card.shape! as RoundedRectangleBorder;
      expect(shape.side.width, 0);
    });
  });
}
