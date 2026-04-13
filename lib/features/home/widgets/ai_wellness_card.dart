import 'package:flutter/material.dart';
import '../../../common/widgets/custom_card.dart';
import '../../../core/storage/local_storage.dart';

class AIWellnessCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomCard(
      title: "AI Wellness Engine",
      items: [
        "Yogic Routines",
        "Disease-Based Guidance",
        "Customization"
      ],
      onTap: () {
        LocalStorage.save("last", "AI Wellness");

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("AI Selected")),
        );
      },
    );
  }
}