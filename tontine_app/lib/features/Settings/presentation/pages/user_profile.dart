import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/features/Settings/presentation/pages/edit_profile.dart';

import '../../../../core/common/widgets/circular_progress_indicator.dart';
import '../../../../core/helpers/helper_ functions.dart';
import '../../../Auth/presentation/bloc/auth_bloc.dart';
import '../../../Auth/presentation/pages/login.dart';

class user_profile extends StatefulWidget {
  const user_profile({super.key});

  static route() => MaterialPageRoute(
        builder: (context) => const user_profile(),
      );

  @override
  State<user_profile> createState() => _user_profileState();
}

class _user_profileState extends State<user_profile> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthGetUser());
  }

  @override
  Widget build(BuildContext context) {
    final user = {
      "username": "Marie Tchounga",
      "contact": "+237 694 00 11 22",
      "address": "Douala, Cameroun",
      "imageUrl": "https://i.pravatar.cc/150?img=47",
      "totalCotisation": "500 000 FCFA",
      "tontinesActives": 3,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text("My profile"),
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Action de déconnexion
            },
          ),
        ],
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

          if (state is AuthSuccess) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Partie haute avec image et infos
                  Center(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage:
                              NetworkImage(state.user.imageUrl??"https://i.pravatar.cc/150?img=47"),
                        ),
                        const SizedBox(height: 10),
                        Text(state.user.username,
                            style: Theme.of(context).textTheme.headlineSmall),
                        const SizedBox(height: 5),
                        Text(state.user.contact,
                            style: TextStyle(color: Colors.grey[700])),
                        Text(state.user.address,
                            style: TextStyle(color: Colors.grey[700])),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Statistiques
                  Column(
                    children: [
                      _statCard("Email", state.user.email, Colors.green, Icons.email),
                      const SizedBox(height: 5,),
                      _statCard("Status", state.user.status, Colors.blue, Icons.lock),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Boutons d'action
                  ElevatedButton.icon(
                    onPressed: () {
                      // Naviguer vers la page de modification
                      Navigator.push(context, EditProfile.route());
                    },
                    icon: const Icon(Icons.edit),
                    label: const Text("Update my profile"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),

                  const SizedBox(height: 15),

                  OutlinedButton.icon(
                    onPressed: () {
                      // Déconnexion ou autre action
                      context.read<AuthBloc>().add(
                        AuthLogout(),
                      );
                    },
                    icon: const Icon(Icons.logout, color: Colors.red),
                    label: const Text("Deconnect",
                        style: TextStyle(color: Colors.red)),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.red),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  )
                ],
              ),
            );
          };
          return const SizedBox();
        },
      ),
    );
  }

  Widget _statCard(String label, String value, Color color, IconData icon) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(
          icon,
          color: color,
        ),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
      ),
    );
  }
}
