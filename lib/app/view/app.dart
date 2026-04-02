import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ion_network_mobile/app/router/app_router.dart';
import 'package:ion_network_mobile/app/theme/app_theme.dart';
import 'package:ion_network_mobile/core/extensions/context_extensions.dart';
import 'package:ion_network_mobile/core/utils/constants.dart';
import 'package:ion_network_mobile/injector.dart';
import 'package:ion_network_mobile/l10n/l10n.dart';
import 'package:ion_network_mobile/shared/flash/presentation/blocs/cubit/flash_cubit.dart';
import 'package:ion_network_mobile/shared/theme/presentation/blocs/cubit/theme_cubit.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<FlashCubit>(),
        ),
        BlocProvider(
          create: (_) => getIt<ThemeCubit>(),
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<FlashCubit, FlashState>(
            listener: (context, state) {
              switch (state) {
                case FlashDisappeared():
                  break;
                case FlashAppeared():
                  context.showSnackbar(message: state.message);
              }
            },
          ),
        ],
        child: BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, themeState) {
            return ScreenUtilInit(
              designSize:
                  const Size(ScreenUtilSize.width, ScreenUtilSize.height),
              minTextAdapt: true,
              splitScreenMode: true,
              builder: (context, child) {
                return MaterialApp.router(
                  scaffoldMessengerKey: rootScaffoldMessengerKey,
                  debugShowCheckedModeBanner: false,
                  title: 'ION Network',
                  theme: AppTheme.light,
                  darkTheme: AppTheme.dark,
                  themeMode: themeState.themeMode,
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  supportedLocales: AppLocalizations.supportedLocales,
                  routerConfig: router(),
                  builder: (context, widget) {
                    return MediaQuery(
                      data: MediaQuery.of(context)
                          .copyWith(textScaler: TextScaler.noScaling),
                      child: widget!,
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
