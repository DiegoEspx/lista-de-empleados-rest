import 'package:flutter/material.dart';
import 'package:app_flutter_rest/models/employee.dart';
import 'package:app_flutter_rest/services/api_service.dart';
import 'package:app_flutter_rest/widgets/error_message.dart';
import 'package:app_flutter_rest/widgets/employee_card.dart';

class EmployeeListScreen extends StatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  State<EmployeeListScreen> createState() => _EmployeeListScreenState();
}

class _EmployeeListScreenState extends State<EmployeeListScreen> {
  final ApiService _api = ApiService();
  final TextEditingController _searchCtrl = TextEditingController();

  late Future<PaginatedEmployees> _future;
  int _skip = 0;
  final int _limit = 20;
  String? _query;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load({bool reset = true}) {
    if (reset) _skip = 0;
    setState(() {
      _future = _api.getEmployees(limit: _limit, skip: _skip, query: _query);
    });
  }

  Future<void> _onRefresh() async {
    _load(reset: true);
  }

  void _onSearch() {
    _query = _searchCtrl.text.trim().isEmpty ? null : _searchCtrl.text.trim();
    _load(reset: true);
  }

  void _clearSearch() {
    _searchCtrl.clear();
    _query = null;
    _load(reset: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Empleados'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _load(reset: true),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchCtrl,
                    decoration: InputDecoration(
                      hintText: 'Buscar por nombre, usuario, email...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon:
                          _query == null
                              ? null
                              : IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: _clearSearch,
                              ),
                      border: const OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _onSearch(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  icon: const Icon(Icons.search),
                  label: const Text('Buscar'),
                  onPressed: _onSearch,
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<PaginatedEmployees>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return ErrorMessage(
                    message: 'No se pudo cargar: ${snapshot.error}',
                    onRetry: () => _load(reset: true),
                  );
                } else if (!snapshot.hasData ||
                    snapshot.data!.employees.isEmpty) {
                  return const Center(child: Text('Sin resultados'));
                }

                final page = snapshot.data!;
                return RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: page.employees.length,
                    itemBuilder: (context, index) {
                      final emp = page.employees[index];
                      return EmployeeCard(employee: emp);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
