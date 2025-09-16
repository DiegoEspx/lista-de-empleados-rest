import 'package:flutter/material.dart';
import 'package:app_flutter_rest/models/employee.dart';
import 'package:app_flutter_rest/screens/employee_detail_screen.dart';

class EmployeeCard extends StatelessWidget {
  final Employee employee;
  const EmployeeCard({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: employee.image != null ? NetworkImage(employee.image!) : null,
          child: employee.image == null
              ? Text(employee.firstName.isNotEmpty ? employee.firstName[0] : '?')
              : null,
        ),
        title: Text(employee.fullName, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('@${employee.username} • ${employee.email}'),
            if (employee.company != null) ...[
              const SizedBox(height: 4),
              Text('${employee.company!.title} • ${employee.company!.name}'),
            ],
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => EmployeeDetailScreen(employee: employee)),
          );
        },
      ),
    );
  }
}
