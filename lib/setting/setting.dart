import 'package:carticket/other/language.dart';
import 'package:carticket/setting/network.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({Key? key}) : super(key: key);

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/language.png'),
              backgroundColor: Colors.transparent,
            ),
            title: Text('Change Language'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LanguageDart()),
              );
            },
          ),
          Divider(
            height: 1,
            thickness: 1,
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/language.png'),
              backgroundColor: Colors.transparent,
            ),
            title: Text('Network Config'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NetWorkDart()),
              );
            },
          ),
        ],
      ),
    );
    ;
  }
}
