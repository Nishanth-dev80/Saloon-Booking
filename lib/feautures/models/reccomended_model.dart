class ReccomendedModel {
  String status;
  int currentPage;
  int totalPages;
  int totalRecords;
  List<ReccomendedData> data;

  ReccomendedModel({
    required this.status,
    required this.currentPage,
    required this.totalPages,
    required this.totalRecords,
    required this.data,
  });

  factory ReccomendedModel.fromJson(Map<String, dynamic> json) =>
      ReccomendedModel(
        status: json["status"] ?? '',
        currentPage: json["currentPage"] ?? 0 ,
        totalPages: json["totalPages"] ?? 0,
        totalRecords: json["totalRecords"] ?? 0,
        data:
            json["data"] == null
                ? []
                : List<ReccomendedData>.from(
                  json["data"].map((x) => ReccomendedModel.fromJson(x)),
                ),
      );
}

class ReccomendedData {
  String shopName;
  String ownerName;
  String email;
  String shopAddress;
  String phoneNumber;
  double avgRating;
  String shopImg;

  ReccomendedData({
    required this.shopName,
    required this.ownerName,
    required this.email,
    required this.shopAddress,
    required this.phoneNumber,
    required this.avgRating,
    required this.shopImg,
  });

  factory ReccomendedData.fromJson(Map<String, dynamic> json) =>
      ReccomendedData(
        shopName: json["shop_name"] ?? '',
        ownerName: json["owner_name"] ?? '',
        email: json["email"] ?? '',
        shopAddress: json["shop_address"] ?? '',
        phoneNumber: json["phone_number"] ?? 0,
        avgRating: (json["avg_rating"]?? 0.0).toDouble(),
        shopImg: json["shop_img"] ?? '',
      );
}
