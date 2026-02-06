import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/features/Operations/presentation/widgets/BlogCard.dart';

import '../../../../Auth/presentation/bloc/auth_bloc.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();

  static route() => MaterialPageRoute(
        builder: (context) => const HomeView(),
      );
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthIsUserLoggedIn());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: const Column(
            children: [
              // 🧾 Introduction
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  "What is a tontine ?",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 8),
              Text(
                "A tontine is a community savings system in which members "
                "regularly contribute a fixed amount of money, and each member takes turns "
                "receiving the entire pooled sum. "
                "It promotes solidarity, saving, and access to financing among members.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 24),
              Center(
                child: Text(
                  "Available financial operations",
                  style: TextStyle(
                      fontSize: 20,
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              SizedBox(height: 12),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlogCard(
                      title: "Large Tontine",
                      imageUrl: Icons.account_balance,
                      color: Colors.blueAccent,
                      route: "/largetontine",
                    ),
                    BlogCard(
                      title: "Tontine",
                      imageUrl: Icons.add_card,
                      color: Colors.lightBlueAccent,
                      route: "/tontine",
                    ),
                    BlogCard(
                      title: "Presence",
                      imageUrl: Icons.account_balance_wallet_sharp,
                      color: Colors.orangeAccent,
                      route: "/presence",
                    ),
                  ],
                ),
              ),
              //  ),
              SizedBox(
                height: 20,
              ),

              Center(
                  child: Text(
                "Dashboard operations",
                style: TextStyle(
                    fontSize: 20,
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.bold),
              )),
              SizedBox(
                height: 15,
              ),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlogCard(
                        title: "Members",
                        imageUrl: Icons.add_card,
                        color: Colors.blueAccent,
                        route: "/members"),
                    BlogCard(
                        title: "Receiver",
                        imageUrl: Icons.receipt_long,
                        color: Colors.orangeAccent,
                        route: "/receiverPage"),
                    BlogCard(
                        title: "Personal dashboard",
                        imageUrl: Icons.add_box,
                        color: Colors.purple,
                        route: "/tontineView"),
                    BlogCard(
                        title: "penalty",
                        imageUrl: Icons.lock_clock,
                        color: Colors.redAccent,
                        route: "/penaltyPage"),
                    BlogCard(
                        title: "Subscription",
                        imageUrl: Icons.account_balance_rounded,
                        color: Colors.blueAccent,
                        route: "/tontineFormPage"),
                  ],
                ),
              ),

              SizedBox(
                height: 25,
              ),

              Center(
                  child: Text(
                "Other services",
                style: TextStyle(
                    fontSize: 20,
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.bold),
              )),
              SizedBox(
                height: 20,
              ),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    BlogCard(
                        title: "Chat",
                        imageUrl: Icons.chat,
                        color: Colors.blueAccent,
                        route: "/chat"),
                    BlogCard(
                      title: "Settings",
                      imageUrl: Icons.settings,
                      color: Colors.deepOrangeAccent,
                      route: "/settings",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
