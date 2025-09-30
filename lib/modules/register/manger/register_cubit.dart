import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../models/social_app/user_model.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  RegisterCubit() : super(RegisterInitial());

  static RegisterCubit get(context) => BlocProvider.of(context);

  var emailRegisterController = TextEditingController();
  var passwordRegisterController = TextEditingController();
  var nameRegisterController = TextEditingController();
  var phoneRegisterController = TextEditingController();

  Future<void> signUp({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    if (email.isEmpty || password.isEmpty) {
      emit(RegisterFailure(
          errorMessage: "الرجاء إدخال البريد الإلكتروني وكلمة المرور"));
      return;
    }
    emit(RegisterLoading());
    FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password)
        .then((value) {
      userCreate(
        uId: value.user!.uid,
        email: email,
        name: name,
        phone: phone,
      );

    }).catchError((error) {
      emit(RegisterFailure(errorMessage: error.toString()));
    });
  }

  void userCreate({
    required String email,
    required String name,
    required String phone,
    required String uId,
  }) {
    UserModel? userModel = UserModel(
      email: email,
      uId: uId,
      name: name,
      phone: phone,
    );

    FirebaseFirestore.instance
        .collection('users')
        .doc(uId)
        .set(userModel.toMap()!)
        .then((value) {
      // ✅ إنشاء سلة مشتريات فارغة للمستخدم الجديد
      FirebaseFirestore.instance.collection('carts').doc(uId).set({'items': []});

      emit(RegisterSuccess(uId: uId));
    }).catchError((error) {
      emit(RegisterFailure(errorMessage: error.toString()));
    });
  }


  IconData suffix = Icons.visibility;

  bool isPassword = true;

  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix = isPassword ? Icons.visibility : Icons.visibility_off_outlined;

    emit(PasswordVisibilityState()); // 🚀 تحديث الحالة لضمان إعادة البناء
  }
}
