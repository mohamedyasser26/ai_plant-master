import 'dart:convert';
import 'package:http/http.dart' as http;

// Future<List<dynamic>> fetchTrees() async {
//   final String apiUrl = 'https://trefle.io/api/v1/plants?filter_not[image_url]=null&token=dMtjslhod5i_ZeGHFktLGq0rVCP6qkRxQxJcv40ivY8';
//   final response = await http.get(Uri.parse(apiUrl));
//
//   if (response.statusCode == 200) {
//     final data = json.decode(response.body);
//     return data['data'];
//   } else {
//     throw Exception('Failed to load trees');
//   }
// }
