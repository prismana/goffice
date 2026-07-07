import 'package:flutter/material.dart';
import 'package:goffice/model/google_office.dart';
import 'package:goffice/view/detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePage();
}

class _HomePage extends State<HomePage> {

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

          return OfficeCard(
            googleOffice: office,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return DetailPage(googleOffice: office);
              }));
              const snack = SnackBar(content: Text("Ihirrrr!"));
              ScaffoldMessenger.of(context).showSnackBar(snack);
            },
          );
        },
      ),
    );
  }
}

class OfficeCard extends StatelessWidget {
  final GoogleOffice googleOffice;
  final VoidCallback onTap;

  const OfficeCard({
    super.key,
    required this.googleOffice,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [

            // Image
            Expanded(
              flex: 1,
              child: Image.network(
                googleOffice.image,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) {
                  return Center(child: Icon(Icons.error, color: Colors.red));
                },
              ),
            ),

            // Text
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [Text(googleOffice.name), Text(googleOffice.region)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
