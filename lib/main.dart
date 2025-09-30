import 'package:ai/modules/layout/manger/layoyt_state.dart';
import 'package:ai/modules/register/manger/register_cubit.dart';
import 'package:ai/modules/splash/pages/splash_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'core/configurations.dart';
import 'core/single_bloc_observer.dart';
import 'core/theme/theme.dart';
import 'core/utils/preferenc_utils.dart';
import 'modules/cart/manger/cart_cubit.dart';
import 'modules/layout/layout_screen.dart';
import 'modules/layout/manger/layout_cubit.dart';
import 'modules/login/manger/login_cubit.dart';
import 'modules/register/page/register_Screen.dart';
GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();
String language = "en";
void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ✅ تأكد من التهيئة قبل أي عمليات غير متزامنة
  await Configurations.init();
  Bloc.observer = SingleBlocObserver();
  await EasyLocalization.ensureInitialized();
//التعدد اللغوي
  runApp(
    EasyLocalization(
      path: "assets/lang",
      saveLocale: true,
      startLocale: const Locale("ar"),
      useOnlyLangCode: true,
      fallbackLocale: const Locale("en"),
      supportedLocales: const [Locale("ar"), Locale("en")],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => layoutCubit..getTheme()),
          BlocProvider(create: (context) => AuthCubit()),//تسجيل دخول
          BlocProvider(create: (context) => RegisterCubit()),//تسجيل
          BlocProvider(create: (context) => CartCubit()..fetchCartItems()),//سله شراء
        ],
        child: const MyApp(),
      ),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Intl.defaultLocale = context.locale.languageCode;
    language = context.locale.languageCode;
    return ResponsiveSizer(
      builder: (context, orientation, deviceType) {
        return BlocBuilder<LayoutCubit, LayoutState>(
          builder: (context, state) {
            var layoutCubit = BlocProvider.of<LayoutCubit>(context); // ✅ إصلاح الوصول للكيوبت
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              navigatorKey: navigatorKey,
              theme: AppTheme.lightTheme.copyWith(
                pageTransitionsTheme: const PageTransitionsTheme(builders: {
                  TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
                  TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
                }),
              ),
              darkTheme: AppTheme.darkTheme,
              themeMode: layoutCubit.themeMode, // ✅ استخدام `layoutCubit` الصحيح
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              home: SplashScreen(),
            );
          },
        );
      },
    );
  }
}
