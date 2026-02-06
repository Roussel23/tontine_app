import 'package:firebase_auth/firebase_auth.dart';

class DatabaseConst{
  static const String tontineDb="tontine_db";
  static const String userTable = "CREATE TABLE profile(id TEXT PRIMARY KEY, username TEXT NOT NULL , email TEXT NOT NULL , imageurl TEXT  ,address TEXT, contact INTEGER NOT NULL , status TEXT NOT NULL )";

  static const String userTableName="user";

  static String insertUserRequest = "INSERT INTO profile(id,username,email,imageurl,address,contact,status) VALUES (?,?,?,?,?,?,?)";
  static String updateUserRequest = "UPDATE profile SET id = ? , username = ? , email = ? , imageurl = ?,address=?,contact=?, status=? WHERE id = ? ";

  static String updateMessageSuccess ="The user updated successfully !!!";

  static String updateMessageError = "The profile not found";
  static String getAllUserRequest ="SELECT * FROM profile";
  static String getCountUserRequest = "SELECT COUNT(*) FROM profile";
  static String deleteUserRequest = "DELETE FROM profile WHERE id = ?";

}