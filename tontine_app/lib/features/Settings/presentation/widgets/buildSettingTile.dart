import 'package:flutter/material.dart';

Widget buildSettingTile({
  required IconData icon,
  required String title,
  String? subtitle,
  Widget? trailing,
  required VoidCallback onTap,
}) {
  return ListTile(
    leading: Icon(icon, color: Colors.indigo),
    title: Text(title),
    subtitle: subtitle != null ? Text(subtitle) : null,
    trailing: trailing ?? const Icon(Icons.chevron_right),
    onTap: onTap,
  );
}