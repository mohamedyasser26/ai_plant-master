import 'package:ai/modules/layout/layout_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/utils/preferenc_utils.dart';
import '../../login/pages/login_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      uId = PreferenceUtils.getData(key: 'uId');
      if (uId != null) {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => LayoutScreen()));
      } else {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => LoginScreen()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // الخلفية بيضاء
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.eco, size: 100, color: Colors.green.shade700), // أيقونة الشجرة باللون الأخضر
            SizedBox(height: 20),
            Text(
              " Ornamental Tree",
              style: GoogleFonts.cairo(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade700, // النص باللون الأخضر
              ),
            ),
          ],
        ),
      ),
    );
  }
}
