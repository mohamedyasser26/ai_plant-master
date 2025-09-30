import 'package:ai/modules/layout/layout_screen.dart';
import 'package:ai/modules/register/page/register_Screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/componat.dart';
import '../../../core/utils/preferenc_utils.dart';
import '../manger/login_cubit.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
 // ✅ مفتاح النموذج للتحقق من صحة البيانات
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthLoginFailure) {
          showToast(text: "اسم البريد او كلمه السر غير صحيحه ", state: ToastStates.ERROR);
        }
        if (state is AuthLoginSuccess) {
          PreferenceUtils.saveData(
            key: 'uId',
            value: state.uId,
          ).then((value) {
            navigateAndFinish(context, LayoutScreen());
            AuthCubit.get(context).emailController.clear();
            AuthCubit.get(context).passwordController.clear();
          });
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Stack(
            children: [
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
                    child: Form( // ✅ إضافة الـ Form للتحقق من صحة البيانات
                      key: formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "تسجيل الدخول",
                            style: GoogleFonts.cairo(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 20),

                          // ✅ حقل البريد الإلكتروني مع التحقق من صحته
                          TextFormField(
                            controller: AuthCubit.get(context).emailController,
                            decoration: InputDecoration(
                              labelText: "البريد الإلكتروني",
                              prefixIcon: Icon(Icons.email),
                            ),
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "الرجاء إدخال البريد الإلكتروني";
                              } else if (!RegExp(r"^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$")
                                  .hasMatch(value)) {
                                return "البريد الإلكتروني غير صالح";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15),

                          // ✅ حقل كلمة المرور مع التحقق من صحتها
                          TextFormField(
                            controller: AuthCubit.get(context).passwordController,
                            obscureText: AuthCubit.get(context).isPassword,
                            textInputAction: TextInputAction.done,
                            keyboardType: TextInputType.visiblePassword,
                            decoration: InputDecoration(
                              labelText: "كلمة المرور",
                              prefixIcon: Icon(Icons.lock),
                              suffixIcon: IconButton(
                                icon: Icon(AuthCubit.get(context).suffix),
                                onPressed: () {
                                  AuthCubit.get(context).changePasswordVisibility();
                                },
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "الرجاء إدخال كلمة المرور";
                              } else if (value.length < 6) {
                                return "يجب أن تكون كلمة المرور 6 أحرف على الأقل";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 20),

                          // ✅ زر تسجيل الدخول مع منع الإرسال في حالة البيانات غير صحيحة
                          state is AuthLoginLoading
                              ? CircularProgressIndicator()
                              : ElevatedButton(
                            onPressed: () {
                              FocusScope.of(context).unfocus(); // ✅ إغلاق الكيبورد
                              if (formKey.currentState!.validate()) {
                                AuthCubit.get(context).signIn(
                                  email: AuthCubit.get(context)
                                      .emailController
                                      .text,
                                  password: AuthCubit.get(context)
                                      .passwordController
                                      .text,
                                  context: context,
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
                            child: Text("تسجيل الدخول"),
                          ),
                          SizedBox(height: 10),

                          // ✅ زر الانتقال إلى شاشة التسجيل
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => RegisterScreen()));
                            },
                            child: Text(
                              "ليس لديك حساب؟ سجل الآن",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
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
