import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/app.dart';
import 'package:peta_mobile/core/injections/env.dart';
import 'package:peta_mobile/core/local_storage/shared_pref_service.dart';
import 'package:peta_mobile/core/logics/authentication/authentication_cubit.dart';
import 'package:peta_mobile/core/logics/user/user_cubit.dart';
import 'package:peta_mobile/core/repositories/authentication_repository.dart';
import 'package:peta_mobile/features/dashboard/logics/dashboard_bottom_nav_cubit.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:peta_mobile/firebase_options.dart';

// shortcut for app theme
TextTheme appTextTheme(BuildContext context) => Theme.of(context).textTheme;
ColorScheme appColorScheme(BuildContext context) =>
    Theme.of(context).colorScheme;

// Set your environment here
const Environment env = Environment.development;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // init firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // init date formatting
  initializeDateFormatting();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final AuthenticationRepository authenticationRepository =
      AuthenticationRepositoryImpl.create();

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthenticationRepository>(
          create: (context) => authenticationRepository,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthenticationCubit>(
            create:
                (context) =>
                    AuthenticationCubit(authenticationRepository)
                      ..listeningStatus(),
          ),
          BlocProvider<UserCubit>(
            create:
                (context) => UserCubit(
                  authenticationRepository,
                  SharedPreferenceServiceImpl.create(),
                ),
          ),
          BlocProvider(create: (context) => DashboardBottomNavCubit()),
        ],
        child: const App(),
      ),
    );
  }
}
