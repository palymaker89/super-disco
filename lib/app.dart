import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'cubit/popular_people_cubit.dart';
import 'data/popular_people_api.dart';
import 'screens/login_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => PopularPeopleApi(),
      child: BlocProvider(
        create: (context) => PopularPeopleCubit(
          api: context.read<PopularPeopleApi>(),
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Verbose Adventure',
          theme: AppTheme.theme,
          home: const LoginScreen(),
        ),
      ),
    );
  }
}