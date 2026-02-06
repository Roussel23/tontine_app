import 'package:flutter/material.dart';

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
      icon = Icons.lock_clock;
  }

  return Card(
    elevation: 3,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Icon(icon, color: color),
      ),
      title: Text(nom, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text("Statut : $status"),
      trailing: Icon(Icons.chevron_right),
      onTap: () {
        // Afficher détails ou profil du membre
      },
    ),
  );
}
