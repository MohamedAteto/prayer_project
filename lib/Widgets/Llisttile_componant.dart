import 'package:flutter/material.dart';

class LlisttileComponant extends StatelessWidget {
  String Title;
  String Trailing;

  new({required this.Title, required this.Trailing, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Colors.black,
      elevation: 15,
      child: ListTile(
        leading: Icon(Icons.mosque, color: Colors.deepPurple),
        title: Text(Title, style: TextStyle(color: Colors.black)),
        trailing: Text(
          Trailing,
          style: TextStyle(color: Colors.black, fontSize: 15),
        ),
      ),
    );
  }
}
