import 'package:carticket/general/widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

class ContactUsDart extends StatefulWidget {
  const ContactUsDart({Key? key}) : super(key: key);

  @override
  State<ContactUsDart> createState() => _ContactUsDartState();
}

class _ContactUsDartState extends State<ContactUsDart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Contact Us"),
          backgroundColor: bgcolor,
        ),
        body: ListView(
          children: [
            Card(
              child: ListTile(
                leading: Icon(Icons.email),
                title: Text("xxxxxx@gmail.com"),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.web),
                title: Text("xxxxxx.com"),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.facebook),
                title: Text("xxxxxx.com"),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.telegram),
                title: Text("xxxxxx.com"),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.phone),
                title: Text("xxxxxxxxxx"),
              ),
            ),
          ],
        ));
  }
}
