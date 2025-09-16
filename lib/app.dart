import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:message_helper_project/core/router/app_router_config.dart';
import 'package:message_helper_project/core/theme/app_theme.dart';
import 'generated/l10n.dart';

final l10n = S.current;

class MessageHelperApp extends StatefulWidget {
  const MessageHelperApp({super.key});

  @override
  State<MessageHelperApp> createState() => _MessageHelperApp();
}

class _MessageHelperApp extends State<MessageHelperApp> {
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter();
  }

  // final localeCubit = getIt<AppLocaleCubit>();
  // final themeCubit = getIt<AppThemeCubit>();

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        // final locale = context.select(
        //   (AppLocaleCubit localeCubit) => localeCubit.state.locale.localeStr,
        // );
        // final themeMode = context.select(
        //   (AppThemeCubit themeCubit) =>
        //       themeCubit.state.isDarkTheme ? ThemeMode.dark : ThemeMode.light,
        // );
        return MaterialApp.router(
          // locale: locale,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          darkTheme: AppTheme.darkTheme,
          // themeMode: themeMode,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          routerConfig: _appRouter.config(),
        );
      },
    );
  }
}
