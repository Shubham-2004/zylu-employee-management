import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
        'completed_years': 7,
        'is_eligible': true,
      };

      final employee = Employee.fromJson(json);

      expect(employee.id, 1);
      expect(employee.employeeCode, 'EMP001');
      expect(employee.name, 'John Smith');
      expect(employee.email, 'john@example.com');
      expect(employee.designation, 'Developer');
      expect(employee.isActive, true);
      expect(employee.completedYears, 7);
      expect(employee.isEligible, true);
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
          'completed_years': 7,
          'is_eligible': true,
        },
        {
          'id': 2,
          'employee_code': 'EMP002',
          'name': 'Jane',
          'email': 'jane@test.com',
          'designation': 'Dev',
          'joining_date': '2023-01-01T00:00:00.000000Z',
          'is_active': false,
          'completed_years': 3,
          'is_eligible': false,
        },
      ];

      final employees = Employee.fromJsonList(jsonList);

      expect(employees.length, 2);
      expect(employees[0].name, 'John');
      expect(employees[1].name, 'Jane');
    });
  });

  group('EmployeeCard', () {
    Widget _buildCard(Employee employee) {
      return MaterialApp(
        home: Scaffold(
          body: EmployeeCard(employee: employee),
        ),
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
        completedYears: 7,
        isEligible: true,
      );

      await tester.pumpWidget(_buildCard(employee));

      expect(find.text('John Smith'), findsOneWidget);
      expect(find.text('EMP001'), findsOneWidget);
      expect(find.text('john@example.com'), findsOneWidget);
      expect(find.text('Developer'), findsOneWidget);
      expect(find.text('7 years'), findsOneWidget);
      expect(find.text('Active'), findsOneWidget);
    });

    testWidgets('shows inactive status for inactive employee', (WidgetTester tester) async {
      final employee = Employee(
        id: 2,
        employeeCode: 'EMP002',
        name: 'Jane Doe',
        email: 'jane@example.com',
        designation: 'Manager',
        joiningDate: DateTime(2020, 6, 1),
        isActive: false,
        completedYears: 6,
        isEligible: false,
      );

      await tester.pumpWidget(_buildCard(employee));

      expect(find.text('Inactive'), findsOneWidget);
      expect(find.text('Active'), findsNothing);
    });

    testWidgets('has green border for eligible employee', (WidgetTester tester) async {
      final eligibleEmployee = Employee(
        id: 1,
        employeeCode: 'EMP001',
        name: 'Eligible',
        email: 'eligible@test.com',
        designation: 'Dev',
        joiningDate: DateTime(2018, 1, 1),
        isActive: true,
        completedYears: 8,
        isEligible: true,
      );

      await tester.pumpWidget(_buildCard(eligibleEmployee));

      final card = tester.widget<Card>(find.byType(Card));
      final shape = card.shape! as RoundedRectangleBorder;
      expect(shape.side.width, 3);
      expect(shape.side.color, Colors.green.shade700);
    });

    testWidgets('has no border for non-eligible employee', (WidgetTester tester) async {
      final nonEligibleEmployee = Employee(
        id: 2,
        employeeCode: 'EMP002',
        name: 'Not Eligible',
        email: 'not@test.com',
        designation: 'Dev',
        joiningDate: DateTime(2023, 1, 1),
        isActive: true,
        completedYears: 3,
        isEligible: false,
      );

      await tester.pumpWidget(_buildCard(nonEligibleEmployee));

      final card = tester.widget<Card>(find.byType(Card));
      final shape = card.shape! as RoundedRectangleBorder;
      expect(shape.side.width, 0);
    });
  });
}
