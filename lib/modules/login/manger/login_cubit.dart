import 'package:ai/core/componat.dart';
import 'package:ai/modules/login/pages/login_screen.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/preferenc_utils.dart';
import '../../cart/manger/cart_cubit.dart';
part 'login_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  AuthCubit() : super(AuthInitial());

  static AuthCubit get(context)=> BlocProvider.of(context);



  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  Future<void> signIn({
    required String email,
    required String password,
    required BuildContext context
  }) async {

    if (email.isEmpty || password.isEmpty) {
      emit(AuthLoginFailure(errorMessage: "الرجاء إدخال البريد الإلكتروني وكلمة المرور"));
      return;
    }
    emit(AuthLoginLoading());
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      CartCubit.get(context).fetchCartItems();


      emit(AuthLoginSuccess( uId: _auth.currentUser!.uid));
    } catch (e) {
      emit(AuthLoginFailure(errorMessage: e.toString()));
      print(e.toString());
    }
  }

  IconData suffix= Icons.visibility ;
  bool isPassword=true;
  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix = isPassword ? Icons.visibility : Icons.visibility_off_outlined;

    emit(PasswordVisibilityState()); // 🚀 تحديث الحالة لضمان إعادة البناء
  }





  // void signOutFromApp(context)
  //    {
  //   PreferenceUtils.removeData(key: 'uId').then((value)
  //
  //   async {
  //     if (value)
  //     {
  //       navigateAndFinish(context, LoginScreen());
  //       await _auth.signOut();
  //       CartCubit.get(context).clearCart();
  //
  //       emit(AuthInitial());
  //     }
  //   });
  // }




}
