import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'di/git_it.dart';
import 'utils/preferenc_utils.dart';

class Configurations {
  static Future<void> init() async {
    debugPrint("Configurations initialized");
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    configureDependencies();
    await PreferenceUtils.init();
  }
}
