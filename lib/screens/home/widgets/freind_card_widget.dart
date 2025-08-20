import 'package:black_chat_app/screens/auth/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class FreindCardWidget extends StatelessWidget {
  const FreindCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 30),
        Expanded(
          child: Column(
            children: [
              const Text(
                "Wessam REDA",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(title: "Accept", onPressed: () {}),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomButton(onPressed: () {}, title: "Reject"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
