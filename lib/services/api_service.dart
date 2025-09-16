import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:app_flutter_rest/config/constants.dart';
import 'package:app_flutter_rest/models/employee.dart';

class ApiService {
  Future<PaginatedEmployees> getEmployees({
    int limit = 20,
    int skip = 0,
    String? query,
  }) async {
    Uri uri;
    if (query != null && query.trim().isNotEmpty) {
      // búsqueda: /users/search?q=...
      uri = Uri.parse('${AppConstants.baseUrl}${AppConstants.employeesEndpoint}/search')
          .replace(queryParameters: {
        'q': query.trim(),
        'limit': '$limit',
        'skip': '$skip',
        // puedes seleccionar campos para optimizar: 'select': 'id,firstName,lastName,email,phone,username,image,company,address'
      });
    } else {
      // lista: /users?limit=&skip=
      uri = Uri.parse('${AppConstants.baseUrl}${AppConstants.employeesEndpoint}')
          .replace(queryParameters: {
        'limit': '$limit',
        'skip': '$skip',
      });
    }

    final resp = await http.get(uri);
    if (resp.statusCode == 200) {
      final data = json.decode(resp.body);
      final List usersJson = data['users'] ?? [];
      final users = usersJson.map((e) => Employee.fromJson(e)).toList().cast<Employee>();
      return PaginatedEmployees(
        employees: users,
        total: (data['total'] as num?)?.toInt() ?? users.length,
        skip: (data['skip'] as num?)?.toInt() ?? skip,
        limit: (data['limit'] as num?)?.toInt() ?? limit,
      );
    }
    throw Exception('Error getEmployees: ${resp.statusCode}');
  }

  Future<Employee> getEmployeeById(int id) async {
    final uri = Uri.parse('${AppConstants.baseUrl}${AppConstants.employeesEndpoint}/$id');
    final resp = await http.get(uri);
    if (resp.statusCode == 200) {
      return Employee.fromJson(json.decode(resp.body));
    }
    throw Exception('Error getEmployeeById: ${resp.statusCode}');
  }
}

class PaginatedEmployees {
  final List<Employee> employees;
  final int total;
  final int skip;
  final int limit;

  PaginatedEmployees({
    required this.employees,
    required this.total,
    required this.skip,
    required this.limit,
  });

  bool get hasMore => (skip + employees.length) < total;
}
