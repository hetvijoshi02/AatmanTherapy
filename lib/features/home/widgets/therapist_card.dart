import 'package:flutter/material.dart';
import '../../../common/widgets/custom_card.dart';
import '../../../core/storage/local_storage.dart';

class TherapistCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomCard(
      title: "Therapist Booking",
      items: ["Session", "Posture", "Assessment"],
      onTap: () {
        LocalStorage.save("last", "Therapist");
      },
    );
  }
}