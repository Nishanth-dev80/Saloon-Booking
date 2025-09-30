class ReccomendedModel {
  List<ReccomendedData> data;

  ReccomendedModel({required this.data});

  factory ReccomendedModel.fromJson(Map<String, dynamic> json) {
    var list =
        (json['data'] as List).map((e) => ReccomendedData.fromJson(e)).toList();
    return ReccomendedModel(data: list);
  }

  List<ReccomendedData> get items => data;
}

class ReccomendedData {
  final String shopName;
  final String ownerName;
  final String email;
  final String shopAddress;
  final String phoneNumber;
  final String shopImg;
  final String? avgRating;

  ReccomendedData({
    required this.shopName,
    required this.ownerName,
    required this.email,
    required this.shopAddress,
    required this.phoneNumber,
    required this.shopImg,
    this.avgRating,
  });

  factory ReccomendedData.fromJson(Map<String, dynamic> json) => ReccomendedData(
        shopName: json['shop_name'] ?? '',
        ownerName: json['owner_name'] ?? '',
        email: json['email'] ?? '',
        shopAddress: json['shop_address'] ?? '',
        phoneNumber: json['phone_number'] ?? '',
        shopImg: json['shop_img'] ?? '',
        avgRating: json['avg_rating']?.toString(),
      );
}
