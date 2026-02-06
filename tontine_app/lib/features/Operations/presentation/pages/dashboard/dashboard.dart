import 'package:flutter/material.dart';
import 'package:tontine_app/features/Operations/presentation/pages/dashboard/DashboardDetails.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  @override
  Widget build(BuildContext context) {
    final Map<String, int> cotisationsParRubrique = {
      "Grande tontine": 12,
      "Tontine": 18,
      "Présence": 25,
    };

    final int totalMembres = 30;
    final totalCotisations = cotisationsParRubrique.values.reduce((a, b) => a + b);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tableau de bord"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Résumé des chiffres clés
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text("Total Members".toUpperCase(),style: const TextStyle(color: Colors.orangeAccent,fontSize: 16,fontWeight: FontWeight.bold,decoration: TextDecoration.underline),),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatCard("Total members", totalMembres.toString(), Colors.indigo),
                _buildStatCard(" Penalty Total members", "$totalCotisations", Colors.green),
                _buildStatCard("Total presence", "$totalCotisations", Colors.cyan),
              ],
            ),
             Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatCard("Total Large tontine", totalMembres.toString(), Colors.yellow),
                  _buildStatCard("Total Tontine", "$totalCotisations", Colors.orangeAccent),
                ],
              ),


            const SizedBox(height: 20),

            // Détail des cotisations
            Expanded(
              child: ListView(
                children: cotisationsParRubrique.entries.map((entry) {
                  final rubrique = entry.key;
                  final count = entry.value;
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.group),
                      title: Text(rubrique, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text("$count cotisants"),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        // Action : Aller à la liste des membres de cette rubrique
                        Navigator.push(context, DashboardDetailsScreen.route());
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12),
          child: Column(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
