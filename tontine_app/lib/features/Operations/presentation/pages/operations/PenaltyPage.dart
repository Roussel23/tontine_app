import 'package:flutter/material.dart';

import '../../../../../core/common/widgets/SearchInput.dart';

class PenaltyPage extends StatefulWidget {
  const PenaltyPage({super.key});
  static route() => MaterialPageRoute(
    builder: (context) => const PenaltyPage(),
  );

  @override
  State<PenaltyPage> createState() => _PenaltyPageState();
}

class _PenaltyPageState extends State<PenaltyPage> {

  final List<Map<String, dynamic>> utilisateurs = const [
    {
      'nom': 'Jean Mbarga',
      'motif': 'Retard de cotisation',
      'montant': 3000,
      'date': '10/07/2025'
    },
    {
      'nom': 'Aline Ndongo',
      'motif': 'Absence à la réunion',
      'montant': 2000,
      'date': '05/07/2025'
    },
    {
      'nom': 'Roger Tchoumba',
      'motif': 'Double retrait non autorisé',
      'montant': 10000,
      'date': '01/07/2025'
    },
  ];

  void _voirDetails(BuildContext context, String nom) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Détails de la pénalité de $nom")),
    );
    // Tu peux naviguer vers une page de détails ici
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Utilisateurs pénalisés"),
        backgroundColor: Colors.red.shade700,
      ),
      body: Column(
        children: [
          SearchInput(context: context,
            onChanged: (value) {
              print("Recherche: $value");
            },),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(16),
            child: DataTable(
              headingRowColor:
              MaterialStateProperty.all(Colors.red.shade100.withOpacity(0.6)),
              border: TableBorder.all(color: Colors.grey.shade300),
              columns: const [
                DataColumn(label: Text("Nom")),
                DataColumn(label: Text("Motif")),
                DataColumn(label: Text("Montant")),
                DataColumn(label: Text("Date")),
                DataColumn(label: Text("Action")),
              ],
              rows: utilisateurs.map((user) {
                return DataRow(cells: [
                  DataCell(Text(user['nom'])),
                  DataCell(Text(user['motif'])),
                  DataCell(Text("${user['montant']} FCFA")),
                  DataCell(Text(user['date'])),
                  DataCell(
                    TextButton(
                      onPressed: () => _voirDetails(context, user['nom']),
                      child: const Text(
                        "Voir",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                ]);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
