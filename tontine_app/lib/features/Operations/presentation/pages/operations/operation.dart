import 'package:flutter/material.dart';
import 'package:tontine_app/features/Operations/presentation/pages/operations/CotisationFormPage.dart';

import '../../../../Settings/presentation/widgets/buildSettingTile.dart';
import 'TontineFormPage.dart';



class OperationScreen extends StatefulWidget {
  const OperationScreen({super.key});

  @override
  State<OperationScreen> createState() => _OperationScreenState();
  static route() => MaterialPageRoute(
    builder: (context) => const OperationScreen(),
  );

}

class _OperationScreenState extends State<OperationScreen> {
  @override
  Widget build(BuildContext context) {
    final operations = [
      {
        "type": "Large Tontine",
        "montant": 25000,
        "date": "20 Juil 2025",
        "statut": "validée",
        "details": "Cotisation mensuelle - Groupe A"
      },
      {
        "type": "Tontine",
        "montant": 150000,
        "date": "10 Juil 2025",
        "statut": "effectué",
        "details": "Retrait suite au tour de rôle"
      },
      {
        "type": "Presence",
        "montant": 10000,
        "date": "10 Juil 2025",
        "statut": "effectué",
        "details": "Retrait suite au tour de rôle"
      },
      {
        "type": "Pénalty",
        "montant": 5000,
        "date": "01 Juil 2025",
        "statut": "payée",
        "details": "Retard de cotisation"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Financial operations"),
        backgroundColor: Colors.indigo,
      ),
      body: /*Column(
        children: [*/
          ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: operations.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final op = operations[index];
              return InkWell(
                onTap: () => _showOperationDetails(context, op),
                child: Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: Icon(
                      _getIcon(op["type"].toString()),
                      color: _getColor(op["type"].toString()),
                    ),
                    title: Text(op["type"].toString(),
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(op["date"].toString()),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "${op["montant"]} FCFA",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          op["statut"].toString(),
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }

  IconData _getIcon(String? type) {
    switch (type) {
      case "Large Tontine":
        return Icons.wallet;
      case "Tontine":
        return Icons.wallet;
      case "Presence":
        return Icons.food_bank_sharp;
      case "Penalty":
        return Icons.add_alert;
      default:
        return Icons.file_open;
    }
  }

  Color _getColor(String? type) {
    switch (type) {
      case "Large Tontine":
        return Colors.green;
      case "Tontine":
        return Colors.green;
      case "Presence":
        return Colors.blue;
      case "Pénalty":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _showOperationDetails(BuildContext context, Map<String, dynamic> operation) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(operation["type"],
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text("Date"),
              subtitle: Text(operation["date"]),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text("Détails"),
              subtitle: Text(operation["details"]),
            ),
            ListTile(
              leading: const Icon(Icons.attach_money),
              title: const Text("Montant"),
              subtitle: Text("${operation["montant"]} FCFA"),
            ),
            ListTile(
              leading: const Icon(Icons.check_circle_outline),
              title: const Text("Statut"),
              subtitle: Text(operation["statut"]),
            ),
          ],
        ),
      ),
    );
  }
}
