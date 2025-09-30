import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:flutter/services.dart' show rootBundle;

// شاشة الكاميرا لتحليل صورة شجرة الزينة باستخدام Google Vision API
class CameraScreen extends StatefulWidget {
  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  File? _image;
  String _result = "التقط صورة لشجرة الزينة لمعرفة معلوماتها.";
  bool _isLoading = false;
  List<dynamic> plantDataList = [];
// عند بداية تشغيل الشاشة، نحمل بيانات الأشجار من ملف JSON
  @override
  void initState() {
    super.initState();
    _initializeAsync();
  }

  Future<void> _initializeAsync() async {
    await _loadTreeDetails();
  }

  Future<void> _loadTreeDetails() async {
    final jsonString = await rootBundle.loadString('assets/plant.json');
    plantDataList = jsonDecode(jsonString);
  }

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
      _analyzeImage();
    }
  }

  Map<String, dynamic>? findMatchingTree(String label) {
    label = label.toLowerCase();
    for (final tree in plantDataList) {
      final name = (tree["Name"] ?? "").toString().toLowerCase();
      final scientific = (tree["Scintific name"] ?? "").toString().toLowerCase();
      if (name.contains(label) || scientific.contains(label)) {
        return tree;
      }
    }
    return null;
  }

  Future<void> _analyzeImage() async {
    if (_image == null) return;

    setState(() {
      _isLoading = true;
      _result = 'جاري التحليل...';
    });

    try {
      final String apiKey = "AIzaSyAztrKvbqlhP3cLxuQFq6z32GSlQZZXle4";
      final String url = "https://vision.googleapis.com/v1/images:annotate?key=$apiKey";

      final imageBytes = await _image!.readAsBytes();
      final base64Image = base64Encode(imageBytes);

      final requestBody = {
        "requests": [
          {
            "image": {"content": base64Image},
            "features": [
              {"type": "LABEL_DETECTION", "maxResults": 5}
            ]
          }
        ]
      };

      final response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final labels = data["responses"][0]["labelAnnotations"];

        if (labels != null && labels.isNotEmpty) {
          final importantLabels = labels.sublist(labels.length - 2);
          String resultText = "نتائج التحليل:\n";

          for (var label in importantLabels) {
            final desc = label["description"];
            resultText += "- $desc\n";

            final match = findMatchingTree(desc);
            if (match != null) {
              resultText += "💰 السعر: ${match["Price (depending on size)"]}\n";
              resultText += "💧 الري: ${match["Irrigation rates"]}\n";
              resultText += "🌡 الحرارة: ${match["Optimal temperature for growth"]}\n";
            }
          }

          setState(() {
            _result = resultText;
          });
        } else {
          setState(() {
            _result = "لم يتم التعرف على أي شجرة.";
          });
        }
      } else {
        setState(() {
          _result = "❌ خطأ في تحليل الصورة.";
        });
      }
    } catch (e) {
      setState(() {
        _result = "🔥 حصل خطأ: $e";
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
// واجهة المستخدم التي تعرض صورة الكاميرا والنتائج وأزرار التحكم

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("تحليل الأشجار")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "تعرف على الأشجار الزينة",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(_result, style: TextStyle(fontSize: 16)),
              SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    _image != null ? Image.file(_image!, height: 200) : Container(),
                    SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: _pickImage,
                      icon: Icon(Icons.camera),
                      label: Text("التقاط صورة"),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        textStyle: TextStyle(fontSize: 18),
                        backgroundColor: Colors.green[700],
                      ),
                    ),
                    if (_isLoading) CircularProgressIndicator()
                  ],
                ),
              ),
              RefreshIndicator(
                onRefresh: () async {
                  await _analyzeImage();
                },
                child: SizedBox(
                  height: 300,
                  child: ListView(
                    physics: AlwaysScrollableScrollPhysics(),
                    children: [
                      ElevatedButton(
                        onPressed: _analyzeImage,
                        child: Text("تحليل صورة"),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
