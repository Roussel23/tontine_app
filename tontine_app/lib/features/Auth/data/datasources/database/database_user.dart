// import 'dart:async';
// import 'package:flutter/cupertino.dart';
//
// import 'package:path/path.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sqflite/sqflite.dart';
// import 'package:tontine_app/core/constants/database_const.dart';
//
// import 'package:tontine_app/features/Auth/data/models/user_model.dart';
//
// class UserDataBase {
//   static final UserDataBase instance = UserDataBase();
//
//   static Database _database = OpenDatabaseOptions(version: 1) as Database;
//
//
//   Future<Database> get database async {
//     if (_database != null) return _database;
//     _database = await initDB();
//     return _database;
//   }
//
//   _openDb() async {
//     await openDatabase(
//       join(await getDatabasesPath(), DatabaseConst.tontineDb),
//       onCreate: (db, version) async {
//         if (db == null) {
//           return db.execute(DatabaseConst.userTable);
//         }
//         await db.close();
//       },
//       version: 1,
//     );
//   }
//
//   initDB() async {
//     WidgetsFlutterBinding.ensureInitialized();
//     return _openDb();
//   }
//
//   deleteDB() async {
//     await deleteDatabase(_openDb());
//   }
//
//   void insertUser(UserModel user) async {
//     final Database db = await database;
//
//     await db.insert(
//       DatabaseConst.userTableName,
//       user.toMap(),
//       conflictAlgorithm: ConflictAlgorithm.replace,
//     );
//     await db.close();
//   }
//
//   //  Methode 2
//   void addUser(UserModel user) async {
//     await (database as Database).transaction((txn) async {
//       await txn.rawInsert(DatabaseConst.insertUserRequest, [
//         user.idUser,
//         user.username,
//         user.email,
//         user.imageUrl,
//         user.address,
//         user.contact
//       ]);
//     });
//   }
//
//   void updateUser(UserModel user) async {
//     final Database db = await database;
//     await db.update(DatabaseConst.userTableName, user.toMap(),
//         where: "id = ?", whereArgs: [user.idUser]);
//     await db.close();
//   }
//
//   //Methode 2
//   Future<String?> updateUser2(UserModel user) async {
//     int result = await (database as Database)
//         .rawUpdate(DatabaseConst.updateUserRequest, [
//       user.idUser,
//       user.username,
//       user.email,
//       user.imageUrl,
//       user.address,
//       user.contact,
//       user.idUser
//     ]);
//     await (database as Database).close();
//
//     if (result != null) {
//       return DatabaseConst.updateMessageSuccess;
//     }
//     return DatabaseConst.updateMessageError;
//   }
//
//   void deleteUser(String id) async {
//     final Database db = await database;
//     // db.batch();
//     db.delete(DatabaseConst.userTableName,
//         where: "id = ?", whereArgs: [id]);
//     await db.close();
//   }
//
//   //Methode 2
//   deleteUserById(String id) async {
//     int count = await (database as Database)
//         .rawDelete(DatabaseConst.deleteUserRequest, [id]);
//   }
//
//   //Methode 3
//
//   Future<UserModel?> getUser(String id) async {
//     final Database db = await database;
//     List<Map<String, dynamic>> maps =
//         await db.query(DatabaseConst.userTableName,
//             columns: [
//               "username",
//               "email",
//               "imageurl",
//               "address",
//               "contact"
//             ],
//             where: "id = ?",
//             whereArgs: [id]);
//
//     if (maps.isNotEmpty) {
//       return UserModel.fromMap(maps.first);
//     }
//     return null;
//   }
//
//
//   Future<UserModel?> getUserData() async {
//     final Database db = await database;
//     List<Map<String, dynamic>> maps =
//     await db.query(DatabaseConst.userTableName,
//         columns: [
//           "username",
//           "email",
//           "imageurl",
//           "address",
//           "contact",
//           "status"
//         ],
//         where: "id = ?",
//         whereArgs: [getItem("id")]);
//
//     if (maps.isNotEmpty) {
//       return UserModel.fromMap(maps.first);
//     }
//     return null;
//   }
//
//   Future<List<UserModel>?> getUsers() async {
//     final Database db = await database;
//     final List<Map<String, dynamic>> maps =
//         await db.query(DatabaseConst.userTableName);
//     List<UserModel> users = List.generate(maps.length, (index) {
//       return UserModel.fromMap(maps[index]);
//     });
//
//     if (users.isEmpty) {
//       return null;
//     }
//     await db.close();
//
//     return users;
//   }
//
//   //Methode 2
//   getAllUser() async {
//     await (database as Database).rawQuery(DatabaseConst.getAllUserRequest);
//     await (database as Database).close();
//   }
//
// //Conter les utilisateurs
//   getCountUser() async {
//     int? count = Sqflite.firstIntValue(await (database as Database)
//         .rawQuery(DatabaseConst.getCountUserRequest));
//     await (database as Database).close();
//     return count;
//   }
//
//   saveIdUserAndUsernameInLocalStorage(String id, String username) async {
//     SharedPreferences pref = await SharedPreferences.getInstance();
//     pref.setString("id", id);
//     pref.setString("username", username);
//   }
//
//   getItem(String name) async {
//     SharedPreferences pref = await SharedPreferences.getInstance();
//     return pref.getString(name);
//   }
//
//   saveItemInLocalStorage(String itemName, String item) async {
//     SharedPreferences pref =
//         await SharedPreferences.getInstance();
//     pref.setString(itemName, item);
//   }
//
// }


import 'package:flutter/cupertino.dart';
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

import '../../../../../core/constants/database_const.dart';
import '../../models/user_model.dart';

class UserDataBase {
  static final UserDataBase instance = UserDataBase._initDB();

  static Database? _database;


  UserDataBase._initDB();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    WidgetsFlutterBinding.ensureInitialized();
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, DatabaseConst.tontineDb);

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(DatabaseConst.userTable);
      },
    );
    print("table creee&&&&&&&&&&&&&&&&&&&");
  }

  Future<void> deleteDB() async {
    final path = join(await getDatabasesPath(), DatabaseConst.tontineDb);
    await deleteDatabase(path);
    _database = null;
  }

  Future<void> insertUser(UserModel user) async {
    final db = await database;
    await db.insert(
      DatabaseConst.userTableName,
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> addUser(UserModel user) async {
    final db = await database;
    print('TTtttttttttttt');
    print(db);
    print('TTtttttttttttt');
    await db.transaction((txn) async {
      await txn.rawInsert(DatabaseConst.insertUserRequest, [
        user.idUser,
        user.username,
        user.email,
        user.imageUrl,
        user.address,
        user.contact,
        user.status
      ]);
    });
  }

  Future<void> updateUser(UserModel user) async {
    final db = await database;
    await db.update(
      DatabaseConst.userTableName,
      user.toMap(),
      where: "id = ?",
      whereArgs: [user.idUser],
    );
  }

  Future<String?> updateUser2(UserModel user) async {
    final db = await database;
    int result = await db.rawUpdate(DatabaseConst.updateUserRequest, [
      user.idUser,
      user.username,
      user.email,
      user.imageUrl,
      user.address,
      user.contact,
      user.idUser,
    ]);

    return result > 0
        ? DatabaseConst.updateMessageSuccess
        : DatabaseConst.updateMessageError;
  }

  Future<void> deleteUser(String id) async {
    final db = await database;
    await db.delete(DatabaseConst.userTableName, where: "id = ?", whereArgs: [id]);
  }

  Future<void> deleteUserById(String id) async {
    final db = await database;
    await db.rawDelete(DatabaseConst.deleteUserRequest, [id]);
  }

  Future<UserModel?> getUser(String id) async {
    final db = await database;
    final maps = await db.query(
      DatabaseConst.userTableName,
      columns: ["username", "email", "imageurl", "address", "contact","status"],
      where: "id = ?",
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  Future<UserModel?> getUserData() async {
    final db = await database;
    final id = await getItem("id");
    final maps = await db.query(
      DatabaseConst.userTableName,
      columns: ["username", "email", "imageurl", "address", "contact", "status"],
      where: "id = ?",
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  Future<List<UserModel>> getUsers() async {
    final db = await database;
    final maps = await db.query(DatabaseConst.userTableName);

    return maps.map((e) => UserModel.fromMap(e)).toList();
  }

  Future<List<Map<String, dynamic>>> getAllUser() async {
    final db = await database;
    return await db.rawQuery(DatabaseConst.getAllUserRequest);
  }

  Future<int?> getCountUser() async {
    final db = await database;
    return Sqflite.firstIntValue(await db.rawQuery(DatabaseConst.getCountUserRequest));
  }

  Future<void> saveIdUserAndUsernameInLocalStorage(String id, String username) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setString("id", id);
    await pref.setString("username", username);
  }

  Future<String?> getItem(String name) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString(name);
  }

  Future<void> saveItemInLocalStorage(String itemName, String item) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setString(itemName, item);
  }
}
