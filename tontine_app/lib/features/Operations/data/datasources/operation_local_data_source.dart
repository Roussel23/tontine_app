import 'package:hive/hive.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tontine_app/features/Operations/data/models/PresenceModel.dart';

import '../models/LargeTontineModel.dart';
import '../models/TontineModel.dart';

abstract interface class OperationLocalDataSource{
  void uploadLocalPresence({required List<PresenceModel> presence});
  PresenceModel? getLocalPresenceById({required String id});
  List<PresenceModel> loadPresences();

  void uploadLocalTontine({required List<TontineModel> tontine});
  TontineModel? getLocalTontineById({required String id});
  List<TontineModel> loadTontines();

  void uploadLocalLargeTontine({required List<LargeTontineModel> largeTontine});
  LargeTontineModel? getLocalLargeTontineById({required String id});
  List<LargeTontineModel> loadLargeTontines();
}


class OperationLocalDataSourceImpl implements OperationLocalDataSource{
  final Box box;
  OperationLocalDataSourceImpl(this.box);
  @override
  LargeTontineModel? getLocalLargeTontineById({required String id}) {
    // 1. Cherche localement dans Hive
    if (box.containsKey(id)) {
      return box.get(id);
    }
    return null;
  }

  @override
  PresenceModel? getLocalPresenceById({required String id}) {
    // 1. Cherche localement dans Hive
    if (box.containsKey(id)) {
      return box.get(id);
    }
    return null;
  }

  @override
  TontineModel? getLocalTontineById({required String id}) {
      // 1. Cherche localement dans Hive
      if (box.containsKey(id)) {
        return box.get(id);
      }
      return null;

  }


  @override
  List<LargeTontineModel> loadLargeTontines() {
    List<LargeTontineModel> largetontines = [];
    box.read(() {
      for (int i = 0; i < box.length; i++) {
        largetontines.add(LargeTontineModel.fromMap(box.get(i.toString())));
      }
    });

    return largetontines;
  }

  @override
  List<PresenceModel> loadPresences() {
      List<PresenceModel> presences = [];
      box.read(() {
        for (int i = 0; i < box.length; i++) {
          presences.add(PresenceModel.fromMap(box.get(i.toString())));
        }
      });

      return presences;
  }

  @override
  List<TontineModel> loadTontines() {
    List<TontineModel> tontines = [];
    box.read(() {
      for (int i = 0; i < box.length; i++) {
        tontines.add(TontineModel.fromMap(box.get(i.toString())));
      }
    });

    return tontines;
  }

  @override
  void uploadLocalLargeTontine({required List<LargeTontineModel> largeTontine}) {
    box.clear();

    box.write(() {
      for (int i = 0; i < largeTontine.length; i++) {
        box.put(i.toString(), largeTontine[i].toMap());
      }
    });
  }

  @override
  void uploadLocalPresence({required List<PresenceModel> presence}) {
    box.clear();

    box.write(() {
      for (int i = 0; i < presence.length; i++) {
        box.put(i.toString(), presence[i].toMap());
      }
    });
  }

  @override
  void uploadLocalTontine({required List<TontineModel> tontine}) {
    box.clear();

    box.write(() {
      for (int i = 0; i < tontine.length; i++) {
        box.put(i.toString(), tontine[i].toMap());
      }
    });
  }

}