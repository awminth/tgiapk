import 'package:carticket/general/widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

class LanguageDart extends StatefulWidget {
  const LanguageDart({Key? key}) : super(key: key);

  @override
  State<LanguageDart> createState() => _LanguageDartState();
}

class _LanguageDartState extends State<LanguageDart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Language"),
          backgroundColor: bgcolor,
        ),
        body: ListView(
          children: [
            GestureDetector(
              onTap: () {
                context.locale = Locale("en", "US");
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('change english language successful.'),
                    duration: Duration(seconds: 2),
                    backgroundColor: Colors.orange,
                  ),
                );
              },
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage('assets/language.png'),
                    backgroundColor: Colors.transparent,
                  ),
                  title: Text('en'.tr()),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                context.locale = Locale("my", "MY");
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('change myanmar language successful.'),
                    duration: Duration(seconds: 2),
                    backgroundColor: Colors.orange,
                  ),
                );
              },
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage('assets/language.png'),
                    backgroundColor: Colors.transparent,
                  ),
                  title: Text('my'.tr()),
                ),
              ),
            )
          ],
        ));
  }
}
