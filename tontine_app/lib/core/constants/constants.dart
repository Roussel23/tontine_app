import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:tontine_app/features/Chat/presentation/pages/chat.dart';
import 'package:tontine_app/features/Operations/presentation/pages/home/HomeView.dart';

import '../../features/Chat/domain/entities/Chat.dart';
import '../../features/Operations/presentation/pages/dashboard/dashboard.dart';
import '../../features/Operations/presentation/pages/home/Home.dart';
import '../../features/Operations/presentation/pages/operations/operation.dart';
import '../../features/Settings/presentation/pages/settings.dart';


// COLORS
const backgroundColor = Colors.black;
var buttonColor = Colors.blueAccent;
var buttonLightColor = Colors.lightBlueAccent;
// var buttonColor = Colors.red[400];
var titleColor = Colors.deepOrangeAccent[900];
const borderColor = Colors.grey;

// FIREBASE
var firebaseAuth = FirebaseAuth.instance;
var firebaseStorage = FirebaseStorage.instance;
var firestore = FirebaseFirestore.instance;

// CONTROLLER
//var authController = AuthController.instance;


List pages = [
  const HomeView(),
  const OperationScreen(),
  const DashboardScreen(),
  const ChatScreen(),
  const SettingsScreen()

];

class Constants {
  static const noConnectionErrorMessage = 'Not connected to a network!';
}
