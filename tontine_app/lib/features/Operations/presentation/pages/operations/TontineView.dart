import 'package:flutter/material.dart';

class TontineView extends StatefulWidget {
  const TontineView({super.key});

  @override
  State<TontineView> createState() => _TontineViewState();
  static route() => MaterialPageRoute(
    builder: (context) => const TontineView(),
  );

}

class _TontineViewState extends State<TontineView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tontine Dashboard"),
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
          const CircleAvatar(
            backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=3"),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Bonjour, Marie 👋",
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 10),
            Text("Voici un résumé de votre activité",
                style: Theme.of(context).textTheme.bodyLarge),

            const SizedBox(height: 20),
            _buildDashboardCards(),

            const SizedBox(height: 30),
            Text("Mes cotisations à venir", style: Theme.of(context).textTheme.titleLarge),

            const SizedBox(height: 10),
            _buildUpcomingContributions(),

            const SizedBox(height: 30),
            Text("Dernières transactions", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            _buildRecentTransactions(),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCards() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _dashboardCard("Large", "150 000 FCFA", Icons.money, Colors.teal),
        _dashboardCard("Tontine", "50 000 FCFA", Icons.add_card, Colors.orange),
        _dashboardCard("Presence", "60 000 FCFA", Icons.money, Colors.blueAccent),
      ],
    );
  }

  Widget _dashboardCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 30, color: color),
              const SizedBox(height: 8),
              Text(value,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(title,
                  style: const TextStyle(color: Colors.grey, fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUpcomingContributions() {
    return Column(
      children: List.generate(2, (index) {
        return const ListTile(
          leading: Icon(Icons.calendar_month, color: Colors.indigo),
          title: Text("Tontine mensuelle"),
          subtitle: Text("Prochaine cotisation: 05 Août 2025"),
          trailing: Text("25 000 FCFA"),
        );
      }),
    );
  }

  Widget _buildRecentTransactions() {
    return const Column(
      children: [
        ListTile(
          leading: Icon(Icons.send, color: Colors.green),
          title: Text("Cotisation envoyée"),
          subtitle: Text("Le 10 Juillet 2025"),
          trailing: Text("25 000 FCFA"),
        ),
        ListTile(
          leading: Icon(Icons.send, color: Colors.red),
          title: Text("Cotisation envoyée"),
          subtitle: Text("Le 05 Juin 2025"),
          trailing: Text("25 000 FCFA"),
        ),
      ],
    );
  }
}
