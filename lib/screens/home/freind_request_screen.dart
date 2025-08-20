import 'dart:io';

import 'package:black_chat_app/core/constants/app_color.dart';
import 'package:black_chat_app/core/constants/app_dimensions.dart';
import 'package:black_chat_app/firebase/database/user_collections.dart';
import 'package:black_chat_app/screens/auth/widgets/custom_button.dart';
import 'package:black_chat_app/screens/auth/widgets/custom_text_form_filed.dart';
import 'package:black_chat_app/screens/home/widgets/freind_card_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FreindRequestScreen extends StatefulWidget {
  FreindRequestScreen({super.key});

  @override
  State<FreindRequestScreen> createState() => _FreindRequestScreenState();
}

class _FreindRequestScreenState extends State<FreindRequestScreen> {
  var searchController = TextEditingController();

  String name = "";
  UserCollections userCollections = UserCollections();
  buildUserImage(String? image) {
    if (image != null && image.startsWith("http")) {
      return NetworkImage(image);
    } else if (image == null) {
      return NetworkImage(
        "https://static.vecteezy.com/system/resources/previews/015/699/372/original/unknown-user-warning-pixel-perfect-gradient-linear-icon-unidentified-internet-user-access-denied-thin-line-color-symbol-modern-style-pictogram-isolated-outline-drawing-vector.jpg",
      );
    } else {
      return FileImage(File(image));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          FreindCardWidget(),
          CustomTextFormFiled(
            onFieldSubmitted: (nameSt) {},
            colorBorder: AppColor.buttonBackground,
            controller: searchController,
            onChanged: (char) {
              name = char;
              setState(() {});
            },
          ),
          Expanded(
            child: (name == "" || name == null)
                ? Center(child: Text("please Enter Name"))
                : StreamBuilder(
                    stream: userCollections.searchByName(name),
                    builder: (context, snapshot) {
                      return (snapshot.connectionState ==
                              ConnectionState.waiting)
                          ? Center(child: CircularProgressIndicator())
                          : ListView.builder(
                              itemBuilder: (context, index) {
                                DocumentSnapshot data =
                                    snapshot.data!.docs[index];
                                return ListTile(
                                  leading: CircleAvatar(
                                    backgroundImage: buildUserImage(
                                      snapshot.data?.docs[index]
                                          .data()
                                          .imageUrl,
                                    ),
                                  ),
                                  title: Text(
                                    snapshot.data?.docs[index].data().name ??
                                        "",
                                  ),
                                );
                              },
                              itemCount: snapshot.data?.docs.length ?? 0,
                            );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
