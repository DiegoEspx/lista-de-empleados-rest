import 'package:flutter/material.dart';
import 'package:app_flutter_rest/models/employee.dart';

class EmployeeDetailScreen extends StatelessWidget {
  final Employee employee;
  const EmployeeDetailScreen({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(employee.fullName)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
            children: [
              CircleAvatar(
                radius: 36,
                backgroundImage: employee.image != null ? NetworkImage(employee.image!) : null,
                child: employee.image == null
                    ? Text(employee.firstName.isNotEmpty ? employee.firstName[0] : '?',
                        style: const TextStyle(fontSize: 24))
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(employee.fullName,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _card('Información personal', [
            _row('Usuario', '@${employee.username}'),
            _row('Email', employee.email),
            _row('Teléfono', employee.phone),
          ]),
          const SizedBox(height: 12),
          _card('Empresa', [
            _row('Nombre', employee.company?.name ?? '-'),
            _row('Cargo', employee.company?.title ?? '-'),
            _row('Departamento', employee.company?.department ?? '-'),
          ]),
          const SizedBox(height: 12),
          _card('Dirección', [
            _row('Dirección', employee.address?.address ?? '-'),
            _row('Ciudad', employee.address?.city ?? '-'),
            _row('Estado', employee.address?.state ?? '-'),
            _row('País', employee.address?.country ?? '-'),
            _row('Código Postal', employee.address?.postalCode ?? '-'),
            _row(
              'Coordenadas',
              (employee.address?.coordinates != null)
                  ? '${employee.address!.coordinates!.lat}, ${employee.address!.coordinates!.lng}'
                  : '-',
            ),
          ]),
        ]),
      ),
    );
  }

  Widget _card(String title, List<Widget> children) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...children,
        ]),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(
          width: 130,
          child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
        ),
        Expanded(child: Text(value)),
      ]),
    );
  }
}
