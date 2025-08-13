import 'dart:convert';

import 'package:carticket/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;

class AttendanceFinancePage extends StatefulWidget {
  String? eyid, month, grade;
  AttendanceFinancePage({Key? key, this.eyid, this.month, this.grade})
      : super(key: key);

  _AttendanceFinancePageState createState() => _AttendanceFinancePageState();
}

class _AttendanceFinancePageState extends State<AttendanceFinancePage> {
  var presentcount = "0";
  var absentcount = "0";
  Future showpresent() async {
    var url = Uri.parse(Config.path + 'attendence.php');

    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showpresent',
          'eyid': widget.eyid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
          'month': widget.month
        }));
    print(response.body);
    if (response.statusCode == 200) {
      setState(() {
        presentcount = response.body;
      });
    } else {}
  }

  Future showabsent() async {
    var url = Uri.parse(Config.path + 'attendence.php');

    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showabsent',
          'eyid': widget.eyid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
          'month': widget.month
        }));
    print(response.body);
    if (response.statusCode == 200) {
      setState(() {
        absentcount = response.body;
      });
    } else {}
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    showpresent();
    showabsent();
  }

  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text('အနှစ်ချုပ် (' + widget.grade! + ')'),
        ),
        body: ListView(
          children: [
            Padding(
              padding: EdgeInsets.all(8.sp),
              child: Card(
                child: ListTile(
                  leading:
                      CircleAvatar(radius: 20.r, child: Icon(Icons.history)),
                  title: Text(
                    "Month : " + widget.month!,
                    style: TextStyle(color: Colors.purple, fontSize: 14.sp),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 7.h,
                      ),
                      Text(
                        'Present Day Count : ' + presentcount,
                        style: TextStyle(fontSize: 13.sp),
                      ),
                      SizedBox(
                        height: 7.h,
                      ),
                      Text(
                        'Absent Day Count : ' + absentcount,
                        style: TextStyle(fontSize: 13.sp),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ));
  }
}
