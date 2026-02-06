import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/features/Auth/presentation/pages/login.dart';
import 'package:tontine_app/features/Settings/presentation/pages/ChangePasswordPage.dart';
import 'package:tontine_app/features/Settings/presentation/pages/user_profile.dart';

import '../../../../core/common/cubits/theme_cubit.dart';
import '../../../../core/common/widgets/circular_progress_indicator.dart';
import '../../../../core/helpers/helper_ functions.dart';
import '../../../Auth/presentation/bloc/auth_bloc.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  static route() => MaterialPageRoute(
    builder: (context) => const SettingsScreen(),
  );

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final ThemeCubit themeCubit;
  late final bool isLight;
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthIsUserLoggedIn());
     themeCubit = context.read<ThemeCubit>();
    isLight = context.watch<ThemeCubit>().state == ThemeMode.dark;
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.indigo,
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthFailure) {
              THelpersFunctions.showSnackBar(context, state.message);
            }
          },
          builder: (context, state) {
            if (state is AuthLoading) {
              return const CircularProgressIndicatorScreen();
            }

            if (state is LogoutSuccess) {
              Navigator.push(context, LoginScreen.route());
            }
        return ListView(
          children: [
            const SizedBox(height: 20),
            _buildSectionHeader("Compte"),
            buildSettingTile(
              icon: Icons.person,
              title: "My profile",
              subtitle: "View or edit my information",
              onTap: () {
                // Naviguer vers la page de profil
                Navigator.push(context, user_profile.route());
              },
            ),
            buildSettingTile(
              icon: Icons.lock,
              title: "Sécurity",
              subtitle: "Change password or enable 2Fa",
              onTap: () {
                Navigator.push(context, ChangePasswordPage.route());
              },
            ),

            const SizedBox(height: 20),
            _buildSectionHeader("Preferences"),
            buildSettingTile(
              icon: Icons.notifications,
              title: "Notifications",
              subtitle: "Manage alerts and reminders",
              onTap: () {},
            ),
            buildSettingTile(
              icon: Icons.room_preferences,
              title: "Theme",
              subtitle: "Light or Dark",
              onTap: () {
                 themeCubit = context.read<ThemeCubit>();
                themeCubit.toggleTheme();

              },
              trailing: Switch(
                value: isLight, // à lier à votre logique de thème
                onChanged: (_){
                   themeCubit = context.read<ThemeCubit>();
                  themeCubit.toggleTheme();},
              ),
            ),
            buildSettingTile(
              icon: Icons.language,
              title: "Language",
              subtitle: "French",
              onTap: () {},
            ),

            const SizedBox(height: 20),
            _buildSectionHeader("Others"),
            buildSettingTile(
              icon: Icons.help,
              title: "Help & support",
              subtitle: "FAQ et assistance",
              onTap: () {},
            ),
            buildSettingTile(
              icon: Icons.info,
              title: "About",
              subtitle: "Version, déveloper, policy",
              onTap: () {},
            ),

            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: OutlinedButton.icon(
                icon: const Icon(Icons.logout, color: Colors.red),
                label: const Text("Deconnect",
                    style: TextStyle(color: Colors.red)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  // Déconnexion
                  context.read<AuthBloc>().add(
                    AuthLogout(),
                  );
                },
              ),
            )
          ],

        );},
      ),
    );
  }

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

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(title.toUpperCase(),
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: Colors.grey)),
    );
  }
}


