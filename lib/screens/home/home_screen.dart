import 'dart:io';

import 'package:black_chat_app/core/constants/app_color.dart';
import 'package:black_chat_app/screens/auth/widgets/custom_icon_button.dart';
import 'package:black_chat_app/screens/auth/widgets/custom_text_form_filed.dart';
import 'package:black_chat_app/screens/home/freind_request_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../firebase/database/models/user_model.dart';
import '../../firebase/database/user_collections.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final UserCollections userCollections = UserCollections();
 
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
      // backgroundColor: AppColor.buttonBackground,
      appBar: AppBar(
        actions: [
          CustomIconButton(
            icon: Icons.search,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => FreindRequestScreen()),
            ),
          ),
        ],
      ),
      body: StreamBuilder(
        stream: userCollections.getUsers(),
        builder: (context, snapshot) {
          List<QueryDocumentSnapshot<UserModel>>? users = snapshot.data?.docs;
          return ListView.builder(
            itemCount: users?.length ?? 0,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(vertical: 3, horizontal: 8),
                decoration: BoxDecoration(
                  color: Color(0xffEAC8A6),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: buildUserImage(
                      users?[index].data().imageUrl ?? "",
                    ),
                    radius: 30,
                  ),
                  title: Text(users?[index].data().name ?? ""),
                  trailing: CustomIconButton(
                    icon: Icons.person_add_alt_1,
                    onPressed: () {},
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class CircleBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width + 130, size.height + 120);
    final radius = 100.0;

    final gradient = RadialGradient(
      colors: [AppColor.primary, AppColor.secondary],
      center: Alignment.centerLeft,
      radius: 0.8,
    );

    final paint = Paint()
      ..shader = gradient.createShader(
        Rect.fromCircle(center: center, radius: radius),
      );

    final paint2 = Paint()
      ..shader = gradient.createShader(
        Rect.fromCircle(center: center, radius: radius),
      );

    canvas.drawCircle(center, radius, paint);
    canvas.drawCircle(Offset(300, 500), radius, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
