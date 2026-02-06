import 'package:flutter/material.dart';

class ReceiverPage extends StatefulWidget {
  const ReceiverPage({super.key});
  static route() => MaterialPageRoute(
    builder: (context) => const ReceiverPage(),
  );

  @override
  State<ReceiverPage> createState() => _ReceiverPageState();
}

class _ReceiverPageState extends State<ReceiverPage> {
  String selectedOperation = "Retrait - Août 2025";

  final List<String> operations = [
    "Retrait - Août 2025",
    "Retrait - Juillet 2025",
    "Retrait - Juin 2025",
  ];

  final Map<String, List<Map<String, String>>> operationData = {
    "Retrait - Août 2025": [
      {"nom": "Marie Tchounga", "status": "bénéficiaire"},
      {"nom": "Joseph Kamga", "status": "en attente"},
      {"nom": "Valérie Ndongo", "status": "déjà servi"},
    ],
    "Retrait - Juillet 2025": [
      {"nom": "Joseph Kamga", "status": "bénéficiaire"},
      {"nom": "Marie Tchounga", "status": "déjà servi"},
      {"nom": "Valérie Ndongo", "status": "en attente"},
    ],
    "Retrait - Juin 2025": [
      {"nom": "Valérie Ndongo", "status": "bénéficiaire"},
      {"nom": "Marie Tchounga", "status": "en attente"},
      {"nom": "Joseph Kamga", "status": "déjà servi"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    final membres = operationData[selectedOperation]!;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des bénéficiaires"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: "Choisir une opération",
                border: OutlineInputBorder(),
              ),
              value: selectedOperation,
              items: operations
                  .map((op) => DropdownMenuItem(
                value: op,
                child: Text(op),
              ))
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    selectedOperation = val;
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                itemCount: membres.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final membre = membres[index];
                  return buildMemberCard(
                    membre["nom"].toString(),
                    membre["status"].toString(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMemberCard(String nom, String status) {
    Color color;
    IconData icon;
    switch (status) {
      case "bénéficiaire":
        color = Colors.green;
        icon = Icons.handshake;
        break;
      case "déjà servi":
        color = Colors.grey;
        icon = Icons.check;
        break;
      case "en attente":
      default:
        color = Colors.orange;
        icon = Icons.access_time;
    }

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(nom, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Statut : $status"),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          // action future
        },
      ),
    );
  }
}
