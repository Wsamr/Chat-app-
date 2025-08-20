// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:black_chat_app/core/constants/firebase_constant.dart';

class UserModel {
  String id;
  String name;
  String imageUrl;
  String email;
  UserModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.email,
  });
  UserModel.fromJson(Map<String, dynamic> json)
    : this(
        id: json[kId],
        name: json[kName],
        email: json[kEmail],
        imageUrl: json[kImageUrl],
      );
  Map<String, dynamic> toJson() {
    return {kId: id, kName: name.toLowerCase(), kEmail: email, kImageUrl: imageUrl};
  }
}
