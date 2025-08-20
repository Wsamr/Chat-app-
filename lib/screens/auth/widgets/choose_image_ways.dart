import 'dart:io';

import 'package:black_chat_app/core/constants/app_color.dart';
import 'package:black_chat_app/screens/auth/widgets/custom_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

enum Color { galary, camera }

class ChooseImageWays extends StatelessWidget {
  ChooseImageWays({super.key, this.imageFile, this.imageFileFun});
  File? imageFile;
  Function(String)? imageFileFun;

  @override
  Widget build(BuildContext context) {
    return CustomIconButton(
      icon: Icons.add,
      onPressed: () async {
        final ImagePicker _picker = ImagePicker();
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            content: Row(
              children: [
                CustomIconButton(
                  icon: Icons.camera_alt_outlined,
                  onPressed: () async {
                    XFile? image = await _picker.pickImage(
                      source: ImageSource.camera,
                      preferredCameraDevice: CameraDevice.front,
                    );
                    if (image != null) {
                      imageFileFun!(image.path);
                    }
                  },
                ),
                CustomIconButton(
                  icon: Icons.phone_android_outlined,
                  onPressed: () async {
                    XFile? image = await _picker.pickImage(
                      source: ImageSource.gallery,
                    );
                    if (image != null) {
                      imageFileFun!(image.path);
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
