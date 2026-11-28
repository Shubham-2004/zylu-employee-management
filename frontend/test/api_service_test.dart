import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:employee_management/services/api_service.dart';

void main() {
  const employee = {
    'id': 1,
    'employee_code': 'EMP001',
    'name': 'John Smith',
    'email': 'john@example.com',
    'designation': 'Developer',
    'joining_date': '2019-01-15',
    'is_active': true,
    'completed_years': 7,
    'is_eligible': true,
  };

  test('uses Dio for employee list and CRUD requests', () async {
    final requests = <RequestOptions>[];
    final dio = Dio(BaseOptions(baseUrl: 'https://example.test/api/'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          requests.add(options);
          final isListRequest = options.path.endsWith('employees');
          handler.resolve(
            Response<Object?>(
              requestOptions: options,
              statusCode: options.method == 'POST' ? 201 : 200,
              data: options.method == 'DELETE'
                  ? null
                  : {
                      'data': isListRequest && options.method == 'GET'
                          ? [employee]
                          : employee,
                    },
            ),
          );
        },
      ),
    );
    final service = ApiService(dio: dio);

    expect((await service.fetchEmployees()).single.name, 'John Smith');
    expect((await service.getEmployee(1)).id, 1);
    expect((await service.createEmployee({'name': 'John'})).id, 1);
    expect((await service.updateEmployee(1, {'name': 'John'})).id, 1);
    await service.deleteEmployee(1);

    expect(requests.map((request) => '${request.method} ${request.uri.path}'), [
      'GET /api/employees',
      'GET /api/employees/1',
      'POST /api/employees',
      'PUT /api/employees/1',
      'DELETE /api/employees/1',
    ]);
  });

  test('surfaces the API message for failed requests', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://example.test/api/'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              response: Response<Object?>(
                requestOptions: options,
                statusCode: 422,
                data: {'message': 'The employee data is invalid.'},
              ),
            ),
          );
        },
      ),
    );

    await expectLater(
      ApiService(dio: dio).fetchEmployees(),
      throwsA(
        isA<ApiException>()
            .having(
              (error) => error.message,
              'message',
              'The employee data is invalid.',
            )
            .having((error) => error.statusCode, 'statusCode', 422),
      ),
    );
  });
}
