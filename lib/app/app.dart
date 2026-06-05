import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/i18n/app_locale.dart';
import '../core/theme/theme_provider.dart';
import '../features/auth/controllers/auth_controller.dart';
import '../features/pet/controllers/pet_controller.dart';
import '../services/auth_service.dart';
import '../services/content_service.dart';
import '../services/firebase_service.dart';
import '../services/pet_stats_service.dart';
import '../services/remote_banner_service.dart';
import '../services/user_service.dart';
import '../services/device_tilt_service.dart';
import 'router.dart';

class AidenApp extends StatelessWidget {
  const AidenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()..load()),
        ChangeNotifierProvider(create: (_) => AppLocale()..load()),
        ChangeNotifierProvider(create: (_) => DeviceTiltService()..start()),
        Provider<AuthService>(create: (_) => AuthService()),
        Provider<UserService>(create: (_) => UserService()),
        Provider<FirebaseService>(create: (_) => FirebaseService()),
        Provider<ContentService>(create: (_) => ContentService()),
        Provider<PetStatsService>(
            create: (ctx) => PetStatsService(ctx.read<FirebaseService>())),
        Provider<RemoteBannerService>(
            create: (_) => RemoteBannerService()),
        ChangeNotifierProvider(
            create: (ctx) => AuthController(
                ctx.read<AuthService>(), ctx.read<UserService>())),
        ChangeNotifierProvider(
            create: (ctx) => PetController(
                ctx.read<FirebaseService>(), ctx.read<UserService>())),
      ],
      child: Consumer<ThemeProvider>(
        builder: (ctx, theme, _) => MaterialApp.router(
          title: 'AIDEN',
          debugShowCheckedModeBanner: false,
          theme: theme.buildTheme(),
          routerConfig: appRouter,
        ),
      ),
    );
  }
}
