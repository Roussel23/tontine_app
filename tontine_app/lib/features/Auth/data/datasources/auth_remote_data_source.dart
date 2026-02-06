import 'dart:ffi';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';


import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tontine_app/core/error/exceptions.dart';
import 'package:tontine_app/features/Auth/data/models/user_model.dart';
import 'package:path/path.dart' as path;
import 'package:uuid/uuid.dart';

import 'database/database_user.dart';


abstract interface class AuthRemoteDataSource {
  Session? get currentUserSession;

  Future<UserModel> signUp({
    required String username,
    required String email,
    required String password,
    String? imageUrl,
    required String address,
    required String contact, required String status,
  });

  Future<UserModel> login({
    required String email,
    required String password,
  });

  Future<UserModel?> getCurrentUserData();

  Future<void> logout();


  Future<UserModel> updateUser({
    String? username,
     String? email,
     String? password,
    String? imageUrl,
    String? address,
    String? contact, String? status,
  });

  Future<UserModel?>geUserById(String iduser) ;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;
  final UserDataBase userDataBase;


  AuthRemoteDataSourceImpl(this.supabaseClient,this.userDataBase);

  @override
  Session? get currentUserSession => supabaseClient.auth.currentSession;

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      print("########33response###################");
      final response = await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );
      print("########responseyyyyy#############################");
      print(response);

      if (response.user == null/*&& response.user!.emailConfirmedAt== null*/) {
        throw const ServerException('User is null!');
      }
      print("########genbmdebjfkjn#############################");
      print(response.user?.email);
      print(response.user!.userMetadata?['imageurl']);
      print("#####################################");
      UserModel userModel = UserModel(
          idUser: response.user!.id,
          username: response.user!.userMetadata?['username'],
          email: response.user!.userMetadata?['email'],
          address: response.user!.userMetadata?['address'],
          contact: response.user!.userMetadata?['contact'],
          status: response.user!.userMetadata?['status'],
      imageUrl: response.user!.userMetadata?['imageurl']);
      print("#######################Succes######");
     // userDataBase.addUser(userModel);

      return UserModel.fromMap(userModel.toMap());
    } on FirebaseAuthException catch (e) {
      throw ServerException(e.message.toString());
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signUp({
    required String username,
    required String email,
    required String password,
     String? imageUrl,
    required String address,
    required String contact,
    required String status,
  }) async {
    try {


      final response = await supabaseClient.auth.signUp(
        password: password,
        email: email,
        data: {
          "username": username,
          "address": address,
          "contact": contact,
          'imageurl': imageUrl,
          'status': status,
        },
      );
      // print(response.user);
      if(imageUrl!=null){
        Future<String> url = uploadPicture(imageUrl!);
      }

      // final user = Supabase.instance.client.auth.currentUser;
      if (response.user == null ) {
        throw const ServerException('User is null!');
      }
      print("################################################");
      // print(response.user.pa)
      final res = await Supabase.instance.client.from('profile').insert({
        'id': response.user!.id,
        'username': response.user!.userMetadata?['username'],
        'contact': response.user!.userMetadata?['contact'],
        'address': response.user!.userMetadata?['address'],
        'imageurl': response.user!.userMetadata?['imageurl'],
        'status': response.user!.userMetadata?['status'],
      });
      print("################################################");
      print(res);
      print("################################################");

      UserModel userModel = UserModel(
          idUser: response.user!.id,
          username: username,
          email: email,
          address: address,
          contact: contact,status: status);
      userDataBase.addUser(userModel);
      return UserModel.fromMap(userModel.toMap());
    } on FirebaseAuthException catch (e) {
      throw ServerException(e.message.toString());
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel?> getCurrentUserData() async {
    try {
      print("######cURRENT USER ##########");
      if (currentUserSession != null) {
        final userData = await supabaseClient.from('profile').select().eq(
          'id',
          currentUserSession!.user.id,
        );
        print(userData);
        print("##################fin########");

        // UserModel userModel = UserModel(
        //   idUser: userData.user.id,
        //   username: response.user!.userMetadata?['username'],
        //   email: response.user!.userMetadata?['email'],
        //   address: response.user!.userMetadata?['address'],
        //   contact: response.user!.userMetadata?['contact'],
        //   status: response.user!.userMetadata?['status'],);

        return UserModel.fromMap(userData.first).copyWith(
          email: currentUserSession!.user.email,
        );
      }
      return null;
    } catch (e) {
      //throw Exception(e.toString());
      return null;
    }
  }

  //sign out
  @override
  Future<void> logout() async {

    try {
      await supabaseClient.auth.signOut();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  Future<String> uploadPicture(String imageUrl) async {
    try {
      final file = File(imageUrl);

      // 📥 Lire les octets du fichier
      final Uint8List bytes = await file.readAsBytes();
      final String fileName = path.basename(imageUrl);

      // final bytes = await image?.readAsBytes();
      // final file = path.basename(image!.path);

      // 📤 Étape 1 : Upload dans Supabase Storage
      final storageResponse = await Supabase.instance.client.storage
          .from('images') // nom du bucket
          .uploadBinary('uploads/$file', bytes, fileOptions: const FileOptions(upsert: true));

      // 🔗 Étape 2 : Récupérer l'URL publique
      String url = Supabase.instance.client.storage
          .from('images')
          .getPublicUrl('uploads/$file');

      return url;
    } catch (e) {
      Exception(e.toString());
      rethrow;
    }
  }


  @override
  Future<UserModel> updateUser({String? username, String? email, String? password, String? imageUrl, String? address, String? contact, String? status}) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }

  @override
  Future<UserModel?> geUserById(String iduser) async {
    try {
      // 1. Récupérer le profil de l'utilisateur
      final profileData = await supabaseClient
          .from('profile')
          .select()
          .eq('id', iduser)
          .single();
      return UserModel.fromMap(profileData).copyWith(
        username: profileData['username'],
        address: profileData['address'],
        email: profileData['email'],
        contact: profileData['contact']
      );

    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
