import 'package:flutter/material.dart';
import '../../../common/widgets/custom_card.dart';
import '../../../core/storage/local_storage.dart';

class FreeCareCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomCard(
      title: "Free Basic Care",
      items: ["Preloaded Techniques"],
      onTap: () {
        LocalStorage.save("last", "Free Care");
      },
    );
  }
}