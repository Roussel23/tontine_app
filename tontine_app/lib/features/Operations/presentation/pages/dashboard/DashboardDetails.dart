import 'package:flutter/material.dart';
import 'package:tontine_app/core/common/widgets/SearchInput.dart';

class DashboardDetailsScreen extends StatefulWidget {
  const DashboardDetailsScreen({super.key});
  static route() => MaterialPageRoute(
    builder: (context) => const DashboardDetailsScreen(),
  );

  @override
  State<DashboardDetailsScreen> createState() => _DashboardDetailsScreenState();
}

class _DashboardDetailsScreenState extends State<DashboardDetailsScreen> {

  final List<Map<String, dynamic>> membres = const [
    {
      'nom': 'Marie Tchounga',
      'role': 'Présidente',
      'telephone': '+237 690 123 456',
      'statut': 'Actif',
    },
    {
      'nom': 'Joseph Kamga',
      'role': 'Trésorier',
      'telephone': '+237 694 456 789',
      'statut': 'Actif',
    },
    {
      'nom': 'Valérie Ndongo',
      'role': 'Membre',
      'telephone': '+237 675 321 999',
      'statut': 'Inactif',
    },
  ];

  void _voirDetail(BuildContext context, String nom) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Détails de $nom")),
    );
    // Tu peux ici faire Navigator.push(...) vers une vraie page de détails
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tontine members"),
        backgroundColor: Colors.indigo,
      ),
      body: Column(
        children: [
          SearchInput(context: context,
            onChanged: (value) {
              print("Recherche: $value");
            },),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: 24,
              headingRowColor: MaterialStateProperty.all(Colors.indigo.shade100),
              border: TableBorder.all(color: Colors.grey.shade300),
              columns: const [
                DataColumn(label: Text('Nom')),
                DataColumn(label: Text('Rôle')),
                DataColumn(label: Text('Téléphone')),
                DataColumn(label: Text('Statut')),
                DataColumn(label: Text('Action')),
              ],
              rows: membres.map((membre) {
                return DataRow(cells: [
                  DataCell(Text(membre['nom'])),
                  DataCell(Text(membre['role'])),
                  DataCell(Text(membre['telephone'])),
                  DataCell(Text(
                    membre['statut'],
                    style: TextStyle(
                      color: membre['statut'] == 'Actif' ? Colors.green : Colors.red,
                    ),
                  )),
                  DataCell(
                    TextButton(
                      onPressed: () => _voirDetail(context, membre['nom']),
                      child: const Text("Voir", style: TextStyle(color: Colors.indigo)),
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
