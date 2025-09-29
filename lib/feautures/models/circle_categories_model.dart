class CircleCategoriesModel {
  String status;
  List<CircleData> data;

  CircleCategoriesModel({required this.status, required this.data});

  factory CircleCategoriesModel.fromJson(Map<String, dynamic> json) =>
      CircleCategoriesModel(
        status: json["status"] ?? '',
        data:
            json["data"] == null
                ? []
                : List<CircleData>.from(
                  json["data"].map((x) => CircleData.fromJson(x)),
                ),
      );
}

class CircleData {
  final int id;
  final int countryId;
  final String categoryName;
  final String categoryImage;

  CircleData({
    required this.id,
    required this.countryId,
    required this.categoryName,
    required this.categoryImage,
  });

  factory CircleData.fromJson(Map<String, dynamic> json) => CircleData(
        id: json["id"] ?? 0,
        countryId: json["country_id"] ?? 0,
        categoryName: json["category_name"] ?? '',
        categoryImage: json["category_image"] ?? '',
      );
}
