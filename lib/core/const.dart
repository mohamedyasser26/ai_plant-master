import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

import '../models/plant_model.dart';

Future<List<Map<String, dynamic>>> fetchTrees() async {
  final String response = await rootBundle.loadString('assets/plant.json');
  final data = json.decode(response);
  print("🌱 JSON Loaded: ${data.length} عنصر");
  return List<Map<String, dynamic>>.from(data);
}