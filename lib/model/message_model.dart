import 'dart:convert';
import 'dart:typed_data';

class MessageModel {
  String? id;
  String? bookingNumber;
  String? bookingId;
  SenderId? senderId;
  List<GroupMember>? recieverId;
  String? data;
  String? dataType;

  bool get isText => dataType == 'text';
  DateTime? time;
  bool sending;

  MessageModel({
    this.id,
    this.sending = false,
    this.bookingNumber,
    this.bookingId,
    this.senderId,
    this.recieverId,
    this.data,
    this.dataType,
    this.time,
  });

  factory MessageModel.fromRawJson(String str) =>
      MessageModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
        id: json["_id"],
        bookingNumber: json["bookingNumber"],
        bookingId: json["bookingId"],
        senderId: json["senderId"] == null
            ? null
            : SenderId.fromJson(json["senderId"]),
        recieverId: json["recieverId"] == null
            ? []
            : List<GroupMember>.from(
                json["recieverId"]!.map((x) => GroupMember.fromJson(x))),
        data: json["data"],
        dataType: json["dataType"],
        time: json["time"] == null
            ? null
            : DateTime.parse(json["time"]).toLocal(),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "bookingNumber": bookingNumber,
        "bookingId": bookingId,
        "senderId": senderId?.toJson(),
        "recieverId": recieverId == null
            ? []
            : List<dynamic>.from(recieverId!.map((x) => x.toJson())),
        "data": data,
        "dataType": dataType,
        "time": time?.toIso8601String(),
      };
}

class GroupMember {
  String? name;
  Uint8List? rawImage;
  String? number;
  String? userRole;
  String? userId;
  String? image;
  int? isSeen;
  String? email;
  bool? isGroupmember;

  GroupMember({
    this.name,
    this.number,
    this.userRole,
    this.userId,
    this.rawImage,
    this.image,
    this.isSeen,
    this.email,
    this.isGroupmember = false,
  });

  factory GroupMember.fromRawJson(String str) =>
      GroupMember.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GroupMember.fromJson(Map<String, dynamic> json) => GroupMember(
        name: json["name"],
        userRole: json["userRole"]?.toString(),
        userId: json["userId"],
        image: json["image"],
        number: json["number"],
        isSeen: json["isSeen"],
        email: json["email"],
        isGroupmember: json["IsGroupmember"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "userRole": userRole,
        "number": number,
        "userId": userId,
        "image": image,
        "isSeen": isSeen,
        "email": email,
        "IsGroupmember": isGroupmember
      };
}

class SenderId {
  String? userId;
  String? name;
  String? profileImage;
  String? userRole;

  SenderId({
    this.userId,
    this.name,
    this.profileImage,
    this.userRole,
  });

  factory SenderId.fromRawJson(String str) =>
      SenderId.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SenderId.fromJson(Map<String, dynamic> json) => SenderId(
        userId: json["userId"],
        name: json["name"],
        profileImage: json["profileImage"],
        userRole: json["userRole"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "name": name,
        "profileImage": profileImage,
        "userRole": userRole,
      };
}
