part of 'init_dependencies.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  _initAuth();
  _initChat();
  _initOperations();

  //await Firebase.initializeApp();
  final supabase = await Supabase.initialize(
    url: AppSecrets.supabaseUrl,
    anonKey: AppSecrets.supabaseAnonKey,
  );

  Hive.defaultDirectory = (await getApplicationDocumentsDirectory()).path;

  // serviceLocator.registerLazySingleton(() => firebaseAuth);
  serviceLocator.registerLazySingleton(() => supabase.client);

  serviceLocator.registerLazySingleton(
    () => Hive.box(name: 'operations'),
  );
  // serviceLocator.registerLazySingleton(
  //   () => Hive.box(name: 'chats'),
  // );

  serviceLocator.registerFactory(() => InternetConnection());

  // core
  serviceLocator.registerLazySingleton(
    () => AppUserCubit(),
  );
  serviceLocator.registerFactory<ConnectionChecker>(
    () => ConnectionCheckerImpl(
      serviceLocator(),
    ),
  );
}

void _initAuth() {
  // Datasource
  serviceLocator
    ..registerFactory<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(
        serviceLocator(),
        serviceLocator(),
      ),
    )
    ..registerFactory<UserDataBase>(() => UserDataBase.instance)
    // Repository
    ..registerFactory<AuthRepository>(
      () => AuthRepositoryImpl(
        serviceLocator(),
        serviceLocator(),

        //A REVOIR
        serviceLocator(),
      ),
    )
    // Usecases
    ..registerFactory(
      () => UserSignUp(
        serviceLocator(),
      ),
    )
    ..registerFactory(
      () => UserLogin(
        serviceLocator(),
      ),
    )
    ..registerFactory(
      () => CurrentUser(
        serviceLocator(),
      ),
    )
    ..registerFactory(
      () => UpdateUser(
        serviceLocator(),
      ),
    )
    ..registerFactory(
      () => UserLogout(
        serviceLocator(),
      ),
    )
    ..registerFactory(
          () => GetUser(
        serviceLocator(),
      ),
    )
    ..registerFactory(
          () => GetUserById(
        serviceLocator(),
      ),
    )
    // Bloc
    ..registerLazySingleton(
      () => AuthBloc(
        userSignUp: serviceLocator(),
        userLogin: serviceLocator(),
        currentUser: serviceLocator(),
        appUserCubit: serviceLocator(),

        //A revoir
        updateUser: serviceLocator(),
        getUserById: serviceLocator(),
        logout: serviceLocator(),
        getUser: serviceLocator(),
      ),
    );
}

void _initOperations() {
  // Datasource
  serviceLocator
    ..registerFactory<OperationRemoteDataSource>(
      () => OperationRemoteDataSourceImpl(
        serviceLocator(),
      ),
    )
    ..registerFactory<OperationLocalDataSource>(
      () => OperationLocalDataSourceImpl(
        serviceLocator(),
      ),
    )
    // Repository
    ..registerFactory<OperationRepository>(
      () => OperationRepositoryImpl(
        serviceLocator(),
        serviceLocator(),
        serviceLocator(),
      ),
    )
    // Usecases
    ..registerFactory(
      () => UploadPresence(
        serviceLocator(),
      ),
    )
    ..registerFactory(
      () => UploadTontine(
        serviceLocator(),
      ),
    )
    ..registerFactory(
      () => UploadLargeTontine(
        serviceLocator(),
      ),
    )
    ..registerFactory(
      () => GetAllPresence(
        serviceLocator(),
      ),
    )
    ..registerFactory(
      () => GetAllTontine(
        serviceLocator(),
      ),
    )
    ..registerFactory(
      () => GetAllLargeTontine(
        serviceLocator(),
      ),
    )

    // Bloc
    ..registerLazySingleton(
      () => OperationBloc(
        uploadPresence: serviceLocator(),
        uploadTontine: serviceLocator(),
        uploadLargeTontine: serviceLocator(),
        getAllPresences: serviceLocator(),
        getAllTontines: serviceLocator(),
        getAllLargeTontines: serviceLocator(),
        getLargeTontineById: serviceLocator(),
        getPresenceById: serviceLocator(),
        getTontineById: serviceLocator(),
      ),
    );
}

void _initChat() {
  // Datasource
  serviceLocator
    ..registerFactory<ChatRemoteDataSource>(
      () => ChatRemoteDataSourceImpl(
        serviceLocator(),
      ),
    )
    ..registerFactory<ChatLocalDataSource>(
      () => ChatLocalDataSourceImpl(
        serviceLocator(),
      ),
    )
    // Repository
    ..registerFactory<ChatRepository>(
      () => ChatRepositoryImpl(
        serviceLocator(),
        serviceLocator(),
        serviceLocator(),
      ),
    )
    ..registerFactory<ChatResponseRepository>(
      () => ChatResponseRepositoryImpl(
        serviceLocator(),
        serviceLocator(),
        serviceLocator(),
      ),
    )
    // Usecases
    ..registerFactory(
      () => UploadChat(
        serviceLocator(),
      ),
    )
    ..registerFactory(
      () => UploadChatResponse(
        serviceLocator(),
      ),
    )
    ..registerFactory(
      () => GetAllChats(
        serviceLocator(),
      ),
    )

    // Bloc
    ..registerLazySingleton(
      () => ChatBloc(
        uploadChat: serviceLocator(),
        uploadChatResponse: serviceLocator(),
        getAllChats: serviceLocator(),
      ),
    );
}
