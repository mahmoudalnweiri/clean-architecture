import 'package:json_annotation/json_annotation.dart';
part 'models.g.dart';

/// Use @JsonKey(name: "") when the variable name in the API is different from the name you use in flutter

class BaseModel {
  int? status;
  String? message;

  BaseModel(this.status, this.message);
}

@JsonSerializable()
class CustomerModel {
  String? id;
  String? name;
  @JsonKey(name: "num_of_notifications")
  int? numOfNotifications;

  CustomerModel(this.id, this.name, this.numOfNotifications);

  // from json
  factory CustomerModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerModelFromJson(json);

  // to json
  Map<String, dynamic> toJson() => _$CustomerModelToJson(this);
}

@JsonSerializable()
class ContactsModel {
  String? phone;
  String? email;
  String? link;

  ContactsModel(this.phone, this.email, this.link);

  //form json
  factory ContactsModel.fromJson(Map<String, dynamic> json) =>
      _$ContactsModelFromJson(json);

  // to json
  Map<String, dynamic> toJson() => _$ContactsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AuthenticationModel extends BaseModel {
  CustomerModel? customer;
  ContactsModel? contacts;

  AuthenticationModel(
    super.status,
    super.message,
    this.customer,
    this.contacts,
  );

  // from json
  factory AuthenticationModel.fromJson(Map<String, dynamic> json) =>
      _$AuthenticationModelFromJson(json);

  // to json
  Map<String, dynamic> toJson() => _$AuthenticationModelToJson(this);
}
