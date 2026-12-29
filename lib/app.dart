import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'pages/splash_screen_page.dart';
import 'theme/app_theme.dart';
import 'view_model/navigation_cubit.dart';
import 'view_model/order_viewmodel.dart';

class QuickBiteApp extends StatelessWidget {
  const QuickBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NavigationCubit(),
      child: BlocProvider(
        create: (_) => OrderViewmodel(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'QuickBite',
          theme: AppTheme.lightTheme,
          home: const SplashPage(),
        ),
      ),
    );
  }
}
