import 'package:ai/core/componat.dart';
import 'package:ai/modules/cart/page/cart_screen.dart';
import 'package:ai/modules/login/manger/login_cubit.dart';
import 'package:ai/modules/order/page/order_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:day_night_switcher/day_night_switcher.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/utils/preferenc_utils.dart';
import '../cart/manger/cart_cubit.dart';
import '../login/pages/login_screen.dart';
import 'manger/layout_cubit.dart';
import 'manger/layoyt_state.dart';

class LayoutScreen extends StatelessWidget {

  LayoutScreen({super.key});
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  Future<Map<String, dynamic>?> getUserData() async {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      DocumentSnapshot userDoc =
      await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (userDoc.exists) {
        return userDoc.data() as Map<String, dynamic>?;
      }
    }
    return null;
  }
  void _showLanguageSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        String currentLanguage = context.locale.languageCode; // ✅ الحصول على اللغة الحالية

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption(context, "English".tr(), const Locale('en'), currentLanguage == 'en'),
            _buildLanguageOption(context, "Arabic".tr(), const Locale('ar'), currentLanguage == 'ar'),
          ],
        );
      },
    );
  }

  Widget _buildLanguageOption(BuildContext context, String title, Locale locale, bool isSelected) {
    return ListTile(
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: isSelected
              ? Theme.of(context).primaryColor // ✅ يغير لون النص بناءً على السمة
              : Colors.grey,
        ),
      ),
      trailing: isSelected ? Icon(Icons.check, color: Theme.of(context).primaryColor) : null,
      onTap: () {
        context.setLocale(locale);
        Navigator.pop(context); // ✅ إغلاق الـ BottomSheet بعد اختيار اللغة
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<LayoutCubit, LayoutState>(
      listener: (context, state) {},
      builder: (context, state) {
        var layoutCubit = LayoutCubit.get(context);

        // جلب بيانات المستخدم من Firebase
        // User? user = FirebaseFirestore.instance.collection('users').doc(FirebaseAuth.instance.currentUser?.uid).get().asStream();
        // print(user?.name);

        return Scaffold(
          key: scaffoldKey,
          appBar:  AppBar(
            elevation: 5,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor, // لون الخلفية يتغير مع الثيم

            iconTheme: IconThemeData(color: Theme.of(context).iconTheme.color), // يجعل أيقونة الـ Drawer باللون الأبيض

            title: Text(layoutCubit.screenTitles[layoutCubit.selectedIndex]).tr()   ,
           // titleTextStyle: TextStyle(color: Colors.white, fontSize: 20) ,
            centerTitle: true,
          //  backgroundColor: Colors.green[700],
            actions: [
              BlocBuilder<CartCubit, List<Map<String, dynamic>>>(
                builder: (context, cartCount) {
                  return Stack(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => CartScreen()),
                          );
                        },
                        icon: Icon(Icons.shopping_cart, size: 28),
                      ),
                      if (cartCount.isNotEmpty)
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            padding: EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${cartCount.length}', // ✅ الحل هنا
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
            // leading: BlocBuilder<CartCubit, List<Map<String, dynamic>>>(
            //   builder: (context, cartCount) {
            //     return Stack(
            //       children: [
            //         IconButton(
            //           onPressed: () {
            //             Navigator.push(
            //               context,
            //               MaterialPageRoute(builder: (context) => CartScreen()),
            //             );
            //           },
            //           icon: Icon(Icons.shopping_cart, size: 28,color: Colors.white,),
            //         ),
            //         if (cartCount.isNotEmpty)
            //           Positioned(
            //             right: 8,
            //             top: 8,
            //             child: Container(
            //               padding: EdgeInsets.all(3),
            //               decoration: BoxDecoration(
            //                 color: Colors.red,
            //                 shape: BoxShape.circle,
            //               ),
            //               child: Text(
            //                 '${cartCount.length}', // ✅ الحل هنا
            //                 style: TextStyle(
            //                   color: Colors.white,
            //                   fontSize: 12,
            //                   fontWeight: FontWeight.bold,
            //                 ),
            //               ),
            //             ),
            //           ),
            //       ],
            //     );
            //   },
            // ),


          ),
          drawer: Drawer(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor, // لون الخلفية يتغير مع الثيم
            child: FutureBuilder<Map<String, dynamic>?>(
              future: getUserData(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData) {
                  return Center(child: Text("لم يتم العثور على بيانات المستخدم"));
                }

                var userData = snapshot.data!;
                return Column(
                  children: [
                    UserAccountsDrawerHeader(
                      accountName: Text(
                        userData['name'] ?? "المستخدم",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).textTheme.bodyLarge?.color, // اجعل اللون ديناميكيًا
                        ),
                      ),
                      accountEmail: Text(
                        userData['email'] ?? "example@email.com",
                        style: TextStyle(
                          color: Theme.of(context).textTheme.bodyMedium?.color, // اجعل اللون ديناميكيًا
                        ),
                      ),
                      currentAccountPicture: CircleAvatar(
                        backgroundImage: userData['photoURL'] != null
                            ? NetworkImage(userData['photoURL'])
                            : NetworkImage("https://www.w3schools.com/w3images/avatar2.png"),
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor, // استخدم لون الثيم الأساسي
                      ),
                    ),
                    DayNightSwitcher(
                      isDarkModeEnabled: layoutCubit.isDark,
                      onStateChanged: (isDarkModeEnabled) {
                        if (isDarkModeEnabled) {
                          layoutCubit.changeTheme(ThemeMode.light);
                        } else {
                          layoutCubit.changeTheme(ThemeMode.dark);
                        }
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.shopping_cart, color: Theme.of(context).iconTheme.color),
                      title: Text("Orders", style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color)).tr(),
                      onTap: () {
                        navigateTo(context, OrdersScreen());
                      },
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.language, color: Theme.of(context).iconTheme.color),
                      title: Text("Update Language", style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color)).tr(),
                      onTap: () => _showLanguageSheet(context),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.logout, color: Colors.red),
                      title: Text("Logout", style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color)).tr(),
                      onTap: () async {
                        signOut(context);
                        await FirebaseAuth.instance.signOut();
                      },
                    ),
                  ],
                );
              },
            ),
          ),

          body: layoutCubit.screens[layoutCubit.selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            selectedItemColor: Colors.green,
            unselectedItemColor: Colors.grey,
            type: BottomNavigationBarType.fixed,
            currentIndex: layoutCubit.selectedIndex,
            onTap: (index) {
              layoutCubit.changeIndexTab(index);
            },
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: "camera".tr()),
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "home".tr()),
              BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: "contact".tr()),
            ],
          ),
        );
      },
    );
  }
}







