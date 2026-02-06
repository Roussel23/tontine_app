import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tontine_app/features/Operations/data/models/PresenceModel.dart';
import 'package:tontine_app/features/Operations/data/models/TontineModel.dart';
import 'package:tontine_app/features/Operations/domain/entities/LargeTontine.dart';
import 'package:tontine_app/features/Operations/domain/entities/presence.dart';
import 'package:tontine_app/features/Operations/domain/usecases/get_all_tontine.dart';

import '../../../../core/error/exceptions.dart';
import '../models/LargeTontineModel.dart';

abstract interface class OperationRemoteDataSource{
  Future<PresenceModel> uploadPresence(PresenceModel presenceModel);
  Future<List<PresenceModel>> getPresenceById(String id);
  Future<List<PresenceModel>> getAllPresence();

  Future<TontineModel> uploadTontine(TontineModel tontineModel);
  Future<List<TontineModel>> getTontineById(String id);
  Future<List<TontineModel>> getAllTontine();

  Future<LargeTontineModel> uploadLargeTontine(LargeTontineModel largeTontineModel);
  Future<List<LargeTontineModel>> getLargeTontineById(String id);
  Future<List<LargeTontineModel>> getAllLargeTontine();
}


class OperationRemoteDataSourceImpl implements OperationRemoteDataSource{
  final SupabaseClient supabaseClient;
  OperationRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<List<LargeTontineModel>> getAllLargeTontine() async {
    try {
      final largeTontines =
          await supabaseClient.from('largetontine').select('*, profile(username,email,address,contact)');
      return largeTontines
          .map(
            (largeTontine) => LargeTontineModel.fromMap(largeTontine).copyWith(
          posterUsername: largeTontine['profile']['username'],
          posterEmail: largeTontine['profile']['email'],
          posterAddress: largeTontine['profile']['address'],
          posterContact: largeTontine['profile']['contact'],
        ),
      )
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<PresenceModel>> getAllPresence() async{
    try {
      final presences =
          await supabaseClient.from('presence').select('*, profile(username,email,address,contact)');
      return presences
          .map(
            (presence) => PresenceModel.fromMap(presence).copyWith(
          posterUsername: presence['profile']['username'],
          posterEmail: presence['profile']['email'],
          posterAddress: presence['profile']['address'],
          posterContact: presence['profile']['contact'],
        ),
      )
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<TontineModel>> getAllTontine() async {
    try {
      final Tontines =
          await supabaseClient.from('tontine').select('*, profile(username,email,address,contact)');
      return Tontines
          .map(
            (Tontine) => TontineModel.fromMap(Tontine).copyWith(
          posterUsername: Tontine['profile']['username'],
          posterEmail: Tontine['profile']['email'],
          posterAddress: Tontine['profile']['address'],
          posterContact: Tontine['profile']['contact'],
        ),
      )
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<LargeTontineModel>> getLargeTontineById(String id) {
    // TODO: implement getLargeTontineById
    throw UnimplementedError();
  }

  @override
  Future<List<PresenceModel>> getPresenceById(String id) {
    // TODO: implement getPresenceById
    throw UnimplementedError();
  }

  @override
  Future<List<TontineModel>> getTontineById(String id) async {

    try {
      // 1. Récupérer le profil de l'utilisateur
      final profileData = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', id)
          .single();

      // 2. Récupérer toutes les tontines de cet utilisateur
      final tontineList = await supabaseClient
          .from('tontine')
          .select()
          .eq('idt', id); // 🔁 Plusieurs lignes

      // 3. Mapper chaque ligne en TontineModel
      final result = tontineList.map<TontineModel>((tontineData) {
        return TontineModel(
          idt: tontineData['id'],
          iduser: id,
          amount: tontineData['amount'],
          penalty: tontineData['penalty'],
          time: tontineData['time'],
          posterUsername: profileData['username'],
          posterAddress: profileData['address'],
          posterContact: profileData['contact'],
          posterEmail: profileData['email'],
        );
      }).toList();

      return result;

    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<LargeTontineModel> uploadLargeTontine(LargeTontineModel largeTontineModel)async {
    try {
      final largeTontineData =
          await supabaseClient.from('largetontine').insert(largeTontineModel.toMap()).select();

      return LargeTontineModel.fromMap(largeTontineData.first);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<PresenceModel> uploadPresence(PresenceModel presenceModel) async{
    try {
      final PresenceData =
          await supabaseClient.from('presence').insert(presenceModel.toMap()).select();

      return PresenceModel.fromMap(PresenceData.first);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<TontineModel> uploadTontine(TontineModel tontineModel) async {
    try {
      final TontineData =
      await supabaseClient.from('tontine').insert(tontineModel.toMap()).select();

      return TontineModel.fromMap(TontineData.first);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}