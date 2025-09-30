import 'dart:convert';

SuccessFailedModel successFailedModelFromJson(String str) => SuccessFailedModel.fromJson(json.decode(str));

String successFailedModelToJson(SuccessFailedModel data) => json.encode(data.toJson());

class SuccessFailedModel {
    String status;
    List<Error> errors;

    SuccessFailedModel({
        required this.status,
        required this.errors,
    });

    factory SuccessFailedModel.fromJson(Map<String, dynamic> json) => SuccessFailedModel(
        status: json["status"],
        errors: List<Error>.from(json["errors"].map((x) => Error.fromJson(x))),
    );

   String? get message => 'Failed to load data';

    Map<String, dynamic> toJson() => {
        "status": status,
        "errors": List<dynamic>.from(errors.map((x) => x.toJson())),
    };
}

class Error {
    String msg;

    Error({
        required this.msg,
    });

    factory Error.fromJson(Map<String, dynamic> json) => Error(
        msg: json["msg"],
    );

    Map<String, dynamic> toJson() => {
        "msg": msg,
    };
}
