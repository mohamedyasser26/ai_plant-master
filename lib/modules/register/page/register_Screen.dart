import 'package:ai/modules/cart/manger/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/componat.dart';
import '../../../core/utils/preferenc_utils.dart';
import '../../layout/layout_screen.dart';
import '../manger/register_cubit.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKeyRegister = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterFailure) {
          showToast(text: state.errorMessage, state: ToastStates.ERROR);
        }
        if (state is RegisterSuccess) {
          PreferenceUtils.saveData(
            key: 'uId',
            value: state.uId,
          ).then((value) {
            CartCubit.get(context).fetchCartItems();
            navigateAndFinish(context, LayoutScreen());
          });
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Stack(
            children: [
              // الخلفية المتدرجة
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.green.shade700, Colors.green.shade300],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              Center(
                child: GlassContainer(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: SingleChildScrollView(
                      child: Form(
                        key: formKeyRegister,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "إنشاء حساب",
                              style: GoogleFonts.cairo(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 20),

                            // ✅ حقل الاسم
                            TextFormField(
                              controller: RegisterCubit.get(context).nameRegisterController,
                              keyboardType: TextInputType.name,
                              decoration: InputDecoration(
                                labelText: "الاسم",
                                prefixIcon: Icon(Icons.person),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'الرجاء إدخال الاسم';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),

                            // ✅ حقل رقم الهاتف
                            TextFormField(
                              controller: RegisterCubit.get(context).phoneRegisterController,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                labelText: "رقم الهاتف",
                                prefixIcon: Icon(Icons.phone),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'الرجاء إدخال رقم الهاتف';
                                } else if (!RegExp(r'^[0-9]{10,}$').hasMatch(value)) {
                                  return 'رقم الهاتف غير صالح';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),

                            // ✅ حقل البريد الإلكتروني
                            TextFormField(
                              controller: RegisterCubit.get(context).emailRegisterController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                labelText: "البريد الإلكتروني",
                                prefixIcon: Icon(Icons.email),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'الرجاء إدخال البريد الإلكتروني';
                                } else if (!RegExp(r"^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$")
                                    .hasMatch(value)) {
                                  return 'البريد الإلكتروني غير صالح';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),

                            // ✅ حقل كلمة المرور
                            TextFormField(
                              controller: RegisterCubit.get(context).passwordRegisterController,
                              obscureText: RegisterCubit.get(context).isPassword,
                              decoration: InputDecoration(
                                labelText: "كلمة المرور",
                                prefixIcon: Icon(Icons.lock),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    RegisterCubit.get(context).isPassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                  onPressed: () {
                                    RegisterCubit.get(context).changePasswordVisibility();
                                  },
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.length < 6) {
                                  return 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 20),

                            // ✅ زر إنشاء الحساب
                            state is RegisterLoading
                                ? CircularProgressIndicator()
                                : ElevatedButton(
                              onPressed: () {
                                FocusScope.of(context).unfocus(); // ✅ إغلاق الكيبورد قبل التنفيذ
                                if (formKeyRegister.currentState!.validate()) {
                                  RegisterCubit.get(context).signUp(
                                    name: RegisterCubit.get(context).nameRegisterController.text,
                                    phone: RegisterCubit.get(context).phoneRegisterController.text,
                                    email: RegisterCubit.get(context).emailRegisterController.text,
                                    password: RegisterCubit.get(context).passwordRegisterController.text,
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.green,
                                padding: EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: Text("إنشاء الحساب"),
                            ),
                            SizedBox(height: 10),

                            // ✅ زر الذهاب إلى تسجيل الدخول
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text(
                                "لديك حساب؟ سجل الدخول",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class GlassContainer extends StatelessWidget {
  final Widget child;

  const GlassContainer({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: child,
    );
  }
}
