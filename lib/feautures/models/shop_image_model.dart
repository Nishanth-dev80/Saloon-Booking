class ShopImageModel {
  String status;
  List<ShopImgModel> data;

  ShopImageModel({required this.status, required this.data});

  factory ShopImageModel.fromJson(Map<String, dynamic> json) => ShopImageModel(
    status: json["status"] ?? '',
    data:
        json["data"] == null
            ? []
            : List<ShopImgModel>.from(
              json["data"].map((x) => ShopImgModel.fromJson(x)),
            ),
  );
}

class ShopImgModel {
  List<String> shopImages;

  ShopImgModel({required this.shopImages});

  factory ShopImgModel.fromJson(Map<String, dynamic> json) => ShopImgModel(
    shopImages:
        json["shop_images"] == null
            ? []
            : List<String>.from(json["shop_images"].map((x) => x)),
  );
}
