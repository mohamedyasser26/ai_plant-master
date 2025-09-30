import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../core/di/git_it.dart';
import '../../../core/utils/preferenc_utils.dart';
import '../../../main.dart';
import '../../order/page/order_screen.dart';
import '../pages/Camera_screen.dart';
import '../pages/Contact_Screen.dart';
import '../pages/home_screen.dart';
import 'layoyt_state.dart';

LayoutCubit layoutCubit = getIt<LayoutCubit>();
LayoutCubit addLayoutCubitUse = layoutCubit;

@injectable

class LayoutCubit extends Cubit<LayoutState> {
  LayoutCubit(this.prefs) : super(LayoutInitial());
  final PreferenceUtils prefs;


  static LayoutCubit get(context) => BlocProvider.of(context);


  int selectedIndex = 1;


  changeIndexTab(int index) {
    selectedIndex = index;
    emit(ChangeIndex());

  }


  final List<String> screenTitles = [
    "AI",         // 🔹 مفتاح الذكاء الاصطناعي
    "Home",       // 🔹 مفتاح قائمة الأشجار
    "Orders"      // 🔹 مفتاح طلباتي
  ];

  final List<Widget> screens = [
    CameraScreen(),
    TreesListPage(),
    OrdersScreen(),
   // ProfileScreen(),
  ];


  ThemeMode themeMode = ThemeMode.system;
  bool isDark = true;

  changeTheme(ThemeMode theme) {
    if (theme == ThemeMode.dark) {
      themeMode = ThemeMode.light;
      isDark = false;
    } else {
      themeMode = ThemeMode.dark;
      isDark = true;
    }
    saveTheme();
    emit(ChangeThemeDarkSuccess(themeMode)); // Notify listeners
  }
  saveTheme() {
    prefs.setBool("isDark", isDark);
    ThemeDarkSuccess(this.themeMode);
  }
  void getTheme() {
    isDark = prefs.getBool("isDark") ?? false;
    themeMode = isDark ? ThemeMode.dark : ThemeMode.light;

    ThemeDarkSuccess(this.themeMode);
  }

  void updateLanguage() {
    if (navigatorKey.currentContext != null) {
      if (navigatorKey.currentContext!.locale.languageCode == "en") {
        navigatorKey.currentContext!.setLocale(const Locale('ar'));
        navigatorKey.currentState!.context.setLocale(const Locale('ar'));
        language = "ar";
        //  lange = false;
        // emit(updateLangSuccess());

      } else {
        navigatorKey.currentContext!.setLocale(const Locale('en'));
        navigatorKey.currentState!.context.setLocale(const Locale('en'));
        language = "en";

        //emit(updateLangSuccess());

      }
    }
    //homeRepo.updateLanguage();
    emit(updateLangSuccess());
  }


}
