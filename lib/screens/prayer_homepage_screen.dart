import 'package:flutter/material.dart';
import 'package:prayer_project/Widgets/Llisttile_componant.dart';
import 'package:prayer_project/provider/prayer_provider.dart';
import 'package:provider/provider.dart';

class PrayerHomepageScreen extends StatelessWidget {
  const PrayerHomepageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Prayer Times",
          style: TextStyle(fontSize: 30, color: Colors.black),
        ),
      ),
      body: Consumer<prayer_provder>(
        builder: (context, value, child) {
          final data = value.prayerTimes?.prayerModel;
          if (data == null) {
            value.requestPrayers();
            return const Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return LlisttileComponant(
                  Title: data.keys.elementAt(index),
                  Trailing: data.values.elementAt(index),
                );
              },
            );
          }
        },
      ),
    );
  }
}
