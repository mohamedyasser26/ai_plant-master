//تعريف كلاس للنباتات العادية زي الزرع العادي في التطبيق
class Plant {
  final String name;
  final String scientificName;
  final int price;
  final String irrigation;
  final String temperature;
  final String image;

  Plant({
    required this.name,
    required this.scientificName,
    required this.price,
    required this.irrigation,
    required this.temperature,
    required this.image,
  });

  factory Plant.fromJson(Map<String, dynamic> json) {
    return Plant(
      name: json['Name'].split('\r\n')[0],
      scientificName: json['Scintific name'],
      price: json['Price (depending on size)'],
      irrigation: json['Irrigation rates'],
      temperature: json['Optimal temperature for growth'],
      image: json['Image'],
    );
  }
}

class TreeModel {
  final String commonName;
  final String scientificName;
  final int price;
  final String imageUrl;

  TreeModel({
    required this.commonName,
    required this.scientificName,
    required this.price,
    required this.imageUrl,
  });

  factory TreeModel.fromJson(Map<String, dynamic> json) {
    final nameSplit = json['Name'].toString().split('\r\n');
    return TreeModel(
      commonName: nameSplit[0], // الاسم العربي
      scientificName: json['Scintific name'],
      price: json['Price (depending on size)'] ?? 0,
      imageUrl: json['Image'],
    );
  }

  Map<String, dynamic> toJson() => {
    'common_name': commonName,
    'scientific_name': scientificName,
    'bibliography': 'Price: $price',
    'image_url': imageUrl,
    'id': commonName.hashCode, // ID بسيط
  };
}
