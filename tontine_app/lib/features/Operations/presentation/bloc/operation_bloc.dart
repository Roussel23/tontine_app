
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/features/Operations/domain/usecases/get_tontine.dart';
import 'package:tontine_app/features/Operations/domain/usecases/upload_tontine.dart';

import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/LargeTontine.dart';
import '../../domain/entities/presence.dart';
import '../../domain/entities/presence.dart';
import '../../domain/entities/tontine.dart';
import '../../domain/usecases/get_all_large_tontine.dart';
import '../../domain/usecases/get_all_presence.dart';
import '../../domain/usecases/get_all_tontine.dart';
import '../../domain/usecases/get_large_tontine.dart';
import '../../domain/usecases/get_presence.dart';
import '../../domain/usecases/upload_large_tontine.dart';
import '../../domain/usecases/upload_presence.dart';

part 'operation_event.dart';
part 'operation_state.dart';

class OperationBloc extends Bloc<OperationEvent, OperationState> {
  final UploadPresence _uploadPresence;
  final GetAllPresence _getAllPresences;
  final GetPresenceById _getPresenceById;

  final UploadTontine _uploadTontine;
  final GetAllTontine _getAllTontines;
  final GetTontineById _getTontineById;

  final UploadLargeTontine _uploadLargeTontine;
  final GetAllLargeTontine _getAllLargeTontines;
  final GetLargeTontineById _getLargeTontineById;


  OperationBloc({
    required UploadPresence uploadPresence,
    required GetAllPresence getAllPresences,
    required GetPresenceById getPresenceById,

    required UploadTontine uploadTontine,
    required GetAllTontine getAllTontines,
    required GetTontineById getTontineById,

    required UploadLargeTontine uploadLargeTontine,
    required GetAllLargeTontine getAllLargeTontines,
    required GetLargeTontineById getLargeTontineById,
  })  : _uploadPresence = uploadPresence,
        _getAllPresences = getAllPresences,
        _getPresenceById = getPresenceById,

        _uploadTontine = uploadTontine,
        _getAllTontines = getAllTontines,
        _getTontineById = getTontineById,

        _uploadLargeTontine = uploadLargeTontine,
        _getAllLargeTontines = getAllLargeTontines,
        _getLargeTontineById = getLargeTontineById,
        super(OperationInitial()) {
    on<OperationEvent>((event, emit) => emit(OperationLoading()));
    on<PresenceUpload>(_onPresenceUpload);
    on<PresenceByIdUpload>(_onFetchPresenceById);
    on<PresenceFetchAllPresences>(_onFetchAllPresences);

    on<TontineUpload>(_onTontineUpload);
    on<TontineByIdUpload>(_onFetchTontineById);
    on<TontineFetchAllTontines>(_onFetchAllTontines);

    on<LargeTontineUpload>(_onLargeTontineUpload);
    on<LargeTontineByIdUpload>(_onFetchLargeTontineById);
    on<LargeTontineFetchAllLargeTontines>(_onFetchAllLargeTontines);
  }

  void _onPresenceUpload(
      PresenceUpload event,
      Emitter<OperationState> emit,
      ) async {
    final res = await _uploadPresence(
      UploadPresenceParams(amount: event.amount,
          posterId: event.posterId,
          penalty: event.penalty

      ),
    );

    res.fold(
          (l) => emit(OperationFailure(l.message)),
          (r) => emit(OperationUploadSuccess()),
    );
  }


  void _onFetchPresenceById(
      PresenceByIdUpload event,
      Emitter<OperationState> emit,
      ) async {
    final res = await _getPresenceById(
      GetPresenceByIdParams(id: event.id

      ),
    );

    res.fold(
          (l) => emit(OperationFailure(l.message)),
          (r) => emit(OperationUploadSuccess()),
    );
  }

  void _onFetchAllPresences(
      PresenceFetchAllPresences event,
      Emitter<OperationState> emit,
      ) async {
    final res = await _getAllPresences(NoParams());

    res.fold(
          (l) => emit(OperationFailure(l.message)),
          (r) => emit(OperationUploadSuccess()),
    );
  }





void _onTontineUpload(
    TontineUpload event,
    Emitter<OperationState> emit,
    ) async {
  final res = await _uploadTontine(
    UploadTontineParams(amount: event.amount,
        posterId: event.posterId,
        penalty: event.penalty

    ),
  );

  res.fold(
        (l) => emit(OperationFailure(l.message)),
        (r) => emit(OperationUploadSuccess()),
  );
}


void _onFetchTontineById(
    TontineByIdUpload event,
    Emitter<OperationState> emit,
    ) async {
  final res = await _getTontineById(
    GetTontineByIdParams(id: event.id

    ),
  );

  res.fold(
        (l) => emit(OperationFailure(l.message)),
        (r) => emit(OperationUploadSuccess()),
  );
}

void _onFetchAllTontines(
    TontineFetchAllTontines event,
    Emitter<OperationState> emit,
    ) async {
  final res = await _getAllTontines(NoParams());

  res.fold(
        (l) => emit(OperationFailure(l.message)),
        (r) => emit(OperationUploadSuccess()),
  );
}


  void _onLargeTontineUpload(
      LargeTontineUpload event,
      Emitter<OperationState> emit,
      ) async {
    final res = await _uploadLargeTontine(
      UploadLargeTontineParams(amount: event.amount,
          posterId: event.posterId,
          penalty: event.penalty

      ),
    );

    res.fold(
          (l) => emit(OperationFailure(l.message)),
          (r) => emit(OperationUploadSuccess()),
    );
  }


  void _onFetchLargeTontineById(
      LargeTontineByIdUpload event,
      Emitter<OperationState> emit,
      ) async {
    final res = await _getLargeTontineById(
      GetLargeTontineByIdParams(id: event.id

      ),
    );

    res.fold(
          (l) => emit(OperationFailure(l.message)),
          (r) => emit(OperationUploadSuccess()),
    );
  }

  void _onFetchAllLargeTontines(
      LargeTontineFetchAllLargeTontines event,
      Emitter<OperationState> emit,
      ) async {
    final res = await _getAllLargeTontines(NoParams());

    res.fold(
          (l) => emit(OperationFailure(l.message)),
          (r) => emit(OperationUploadSuccess()),
    );
  }
}
