import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/app_router.dart';
import 'core/app_theme.dart';
import 'logic/auth_flow_cubit.dart';
import 'logic/home_cubit.dart';
import 'screen/app_root.dart';

void main() {
  runApp(const BookiaApp());
}

class BookiaApp extends StatelessWidget {
  const BookiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthFlowCubit()..startSplashTimer()),
        BlocProvider(create: (_) => HomeCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Bookia',
        theme: AppTheme.lightTheme,
        routes: AppRouter.routes,
        home: const AppRoot(),
      ),
    );
  }
}
