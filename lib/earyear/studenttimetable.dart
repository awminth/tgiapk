import 'dart:convert';

import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/model/timetablemodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;

class StudentTimeTablePage extends StatefulWidget {
  String? eyid, day;
  StudentTimeTablePage({Key? key, this.eyid, this.day}) : super(key: key);

  _StudentTimeTablePageState createState() => _StudentTimeTablePageState();
}

class _StudentTimeTablePageState extends State<StudentTimeTablePage> {
  List<TimeTableData> passengers = [];
  String gname = "";
  Future show() async {
    var url = Uri.parse(Config.path + 'timetable.php');

    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showtimetable',
          'eyid': widget.eyid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
          'day': widget.day,
        }));
    print(response.body);
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = timetableDataFromJson(response.body);
      setState(() {
        passengers = result.data!.toList();
        gname = passengers[0].gradename!;
      });
    } else {}
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    show();
  }

  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text('$gname Time Table ')),
        body: passengers.length > 0
            ? Padding(
                padding: EdgeInsets.all(8.w),
                child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 4.0,
                            mainAxisSpacing: 4.0),
                    itemCount: passengers.length,
                    itemBuilder: (context, index) {
                      var name = passengers[index]
                          .subjectname![0]
                          .toUpperCase()
                          .toString();
                      return SizedBox(
                        child: Card(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 5.h,
                            ),
                            Text(passengers[index].subjectname!,
                                style: TextStyle(fontSize: 12.sp)),
                            SizedBox(
                              height: 5.h,
                            ),
                            Text(passengers[index].teachername!,
                                style: TextStyle(fontSize: 12.sp)),
                            SizedBox(
                              height: 5.h,
                            ),
                            Text(passengers[index].timename!,
                                style: TextStyle(fontSize: 12.sp)),
                            SizedBox(
                              height: 5.h,
                            ),
                            Text(passengers[index].gradename!,
                                style: TextStyle(fontSize: 12.sp))
                          ],
                        )),
                      );
                    }),
              )
            : Center(child: Text('No Data')));
  }
}
