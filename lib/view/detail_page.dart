import 'package:flutter/material.dart';
import 'package:goffice/model/google_office.dart';

class DetailPage extends StatelessWidget {
  final GoogleOffice googleOffice;
  final String? googleOfficeId;

  DetailPage({
    super.key,
    GoogleOffice? googleOffice,
    this.googleOfficeId
  }) : googleOffice = googleOffice ?? listOfGoogleOffice.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Office Details")),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(googleOffice.image),

            // Office Name
            Container(
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(10.0),
                color: Colors.deepPurple[100],
              ),
              child: Text(
                "${googleOffice.name} Office",
                style: TextStyle(fontSize: 28.0, fontFamily: 'GeistPixel', fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            Container(
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(10.0),
                color: Colors.deepPurple[100],
              ),
              child: Row(
                children: [
                  Text("Id: ", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(googleOffice.id),
                ],
              ),
            ),

            // Region
            Container(
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(10.0),
                color: Colors.deepPurple[100],
              ),
              child: Row(
                children: [
                  Text("Region: ", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(googleOffice.region)
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(10.0),
                color: Colors.deepPurple[100],
              ),
              child: Row(
                children: [
                  Text("Address: ", style: TextStyle(fontWeight: FontWeight.bold)),
                  Expanded(child: Text(googleOffice.address)),
                ],
              ),
            ),

            // Location
            Container(
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(10.0),
                color: Colors.deepPurple[100],
              ),
              child: Row(
                children: [

                  Text("Location: ", style: TextStyle(fontWeight: FontWeight.bold)),
                  Expanded(child: Text("${googleOffice.lat} ${googleOffice.lng}")),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(10.0),
                color: Colors.deepPurple[100],
              ),
              child: Row(
                children: [
                  Text("Phone: ", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(googleOffice.phone),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
