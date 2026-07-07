import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:goffice/model/google_office.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  //static const GoogleOffice office;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Goffice'),
      ),
      body: ListView.builder(
        itemCount: googleOffice.length,
        itemBuilder: (context, index) {
          final office = googleOffice[index];

          return Text(office.name);
        },
      ),
    );
  }
}
