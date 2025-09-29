class ShopIdModel {
  String status;
  Data data;

  ShopIdModel({required this.status, required this.data});

  factory ShopIdModel.fromJson(Map<String, dynamic> json) =>
      ShopIdModel(status: json["status"], data: Data.fromJson(json["data"]));
}

class Data {
  List<Shop> shops;
  List<Amenity> amenities;

  Data({required this.shops, required this.amenities});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    shops: List<Shop>.from(json["shops"].map((x) => Shop.fromJson(x))),
    amenities: List<Amenity>.from(
      json["amenities"].map((x) => Amenity.fromJson(x)),
    ),
  );
}

class Amenity {
  int id;
  String amenity;

  Amenity({required this.id, required this.amenity});

  factory Amenity.fromJson(Map<String, dynamic> json) =>
      Amenity(id: json["id"], amenity: json["amenity"]);

  Map<String, dynamic> toJson() => {"id": id, "amenity": amenity};
}

class Shop {
  int id;
  String sId;
  String categoryId;
  String shopName;
  String ownerName;
  String shopAddress;
  int noOfEmployees;
  String pincode;
  String email;
  String phoneNumber;
  String description;
  String registrationNo;
  String licenseNo;
  String licenceDoc;
  dynamic gstNo;
  dynamic gstDoc;
  int isActive;
  int planId;
  int countryId;
  int stateId;
  dynamic cityId;
  dynamic timeSlotDuration;
  dynamic bookableUntil;
  String websiteUrl;
  String instagramUrl;
  int registrationStatus;
  String youtubeUrl;
  String twitterUrl;
  dynamic latitude;
  dynamic longitude;
  String shopImg;
  String amenities;
  int rescheduleUntil;
  int cancelationUntil;
  dynamic deletedAt;
  DateTime createdAt;
  DateTime updatedAt;
  List<User> users;
  List<Rating> ratings;
  List<dynamic> timeslots;

  Shop({
    required this.id,
    required this.sId,
    required this.categoryId,
    required this.shopName,
    required this.ownerName,
    required this.shopAddress,
    required this.noOfEmployees,
    required this.pincode,
    required this.email,
    required this.phoneNumber,
    required this.description,
    required this.registrationNo,
    required this.licenseNo,
    required this.licenceDoc,
    required this.gstNo,
    required this.gstDoc,
    required this.isActive,
    required this.planId,
    required this.countryId,
    required this.stateId,
    required this.cityId,
    required this.timeSlotDuration,
    required this.bookableUntil,
    required this.websiteUrl,
    required this.instagramUrl,
    required this.registrationStatus,
    required this.youtubeUrl,
    required this.twitterUrl,
    required this.latitude,
    required this.longitude,
    required this.shopImg,
    required this.amenities,
    required this.rescheduleUntil,
    required this.cancelationUntil,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.users,
    required this.ratings,
    required this.timeslots,
  });

  factory Shop.fromJson(Map<String, dynamic> json) => Shop(
    id: json["id"],
    sId: json["s_id"],
    categoryId: json["category_id"],
    shopName: json["shop_name"],
    ownerName: json["owner_name"],
    shopAddress: json["shop_address"],
    noOfEmployees: json["no_of_employees"],
    pincode: json["pincode"],
    email: json["email"],
    phoneNumber: json["phone_number"],
    description: json["description"],
    registrationNo: json["registration_no"],
    licenseNo: json["license_no"],
    licenceDoc: json["licence_doc"],
    gstNo: json["GST_no"],
    gstDoc: json["GST_doc"],
    isActive: json["is_active"],
    planId: json["plan_id"],
    countryId: json["country_id"],
    stateId: json["state_id"],
    cityId: json["city_id"],
    timeSlotDuration: json["time_slot_duration"],
    bookableUntil: json["bookable_until"],
    websiteUrl: json["website_url"],
    instagramUrl: json["instagram_url"],
    registrationStatus: json["registration_status"],
    youtubeUrl: json["youtube_url"],
    twitterUrl: json["twitter_url"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    shopImg: json["shop_img"],
    amenities: json["amenities"],
    rescheduleUntil: json["reschedule_until"],
    cancelationUntil: json["cancelation_until"],
    deletedAt: json["deleted_at"],
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    users: List<User>.from(json["users"].map((x) => User.fromJson(x))),
    ratings: List<Rating>.from(json["ratings"].map((x) => Rating.fromJson(x))),
    timeslots: List<dynamic>.from(json["timeslots"].map((x) => x)),
  );
}

class Rating {
  int id;
  int rating;
  String comment;

  Rating({required this.id, required this.rating, required this.comment});

  factory Rating.fromJson(Map<String, dynamic> json) =>
      Rating(id: json["id"], rating: json["rating"], comment: json["comment"]);
}

class User {
  int id;
  String uId;
  int roleId;
  String name;
  String username;
  String email;
  String mobile;
  String password;
  DateTime dob;
  String address;
  int isActive;
  String userProfile;
  dynamic isLedger;
  String gender;
  String pincode;
  dynamic stateId;
  int countryId;
  String referralCode;
  int walletPoints;
  int shopId;
  String otp;
  dynamic otpExp;
  int otpVerified;
  dynamic resetToken;
  dynamic resetTokenExp;
  dynamic loginCount;
  dynamic lastLogin;
  dynamic deletedAt;
  DateTime createdAt;
  DateTime updatedAt;

  User({
    required this.id,
    required this.uId,
    required this.roleId,
    required this.name,
    required this.username,
    required this.email,
    required this.mobile,
    required this.password,
    required this.dob,
    required this.address,
    required this.isActive,
    required this.userProfile,
    required this.isLedger,
    required this.gender,
    required this.pincode,
    required this.stateId,
    required this.countryId,
    required this.referralCode,
    required this.walletPoints,
    required this.shopId,
    required this.otp,
    required this.otpExp,
    required this.otpVerified,
    required this.resetToken,
    required this.resetTokenExp,
    required this.loginCount,
    required this.lastLogin,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    uId: json["u_id"],
    roleId: json["role_id"],
    name: json["name"],
    username: json["username"],
    email: json["email"],
    mobile: json["mobile"],
    password: json["password"],
    dob: DateTime.parse(json["DOB"]),
    address: json["address"],
    isActive: json["is_active"],
    userProfile: json["user_profile"],
    isLedger: json["is_ledger"],
    gender: json["gender"],
    pincode: json["pincode"],
    stateId: json["state_id"],
    countryId: json["country_id"],
    referralCode: json["referral_code"],
    walletPoints: json["wallet_points"],
    shopId: json["shop_id"],
    otp: json["otp"],
    otpExp: json["otp_exp"],
    otpVerified: json["otp_verified"],
    resetToken: json["reset_token"],
    resetTokenExp: json["reset_token_exp"],
    loginCount: json["login_count"],
    lastLogin: json["last_login"],
    deletedAt: json["deleted_at"],
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
  );
}
