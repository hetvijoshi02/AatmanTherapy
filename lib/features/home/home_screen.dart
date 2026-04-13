import 'package:flutter/material.dart';
import '../../core/storage/local_storage.dart';
import 'widgets/ai_wellness_card.dart';
import 'widgets/free_care_card.dart';
import 'widgets/therapist_card.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String lastClicked = "None";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() {
    final data = LocalStorage.get("last");
    setState(() {
      lastClicked = data ?? "None";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Yoga Wellness"),
      ),
      body: Column(
        children: [
          SizedBox(height: 10),
          Text("Last Clicked: $lastClicked",
              style: TextStyle(fontSize: 16)),

          Expanded(
            child: ListView(
              children: [
                AIWellnessCard(),
                FreeCareCard(),
                TherapistCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}