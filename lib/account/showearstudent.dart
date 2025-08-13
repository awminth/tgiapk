import 'dart:convert';

import 'package:carticket/account/earyearhome.dart';
import 'package:carticket/config.dart';
import 'package:carticket/drawer/studentprofile.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/model/studentmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;

class ShowEARStudentPage extends StatefulWidget {
  String? eyid;
  ShowEARStudentPage({Key? key, this.eyid}) : super(key: key);

  _ShowEARStudentPageState createState() => _ShowEARStudentPageState();
}

class _ShowEARStudentPageState extends State<ShowEARStudentPage> {
  List<StudentData> passengers = [];

  Future show() async {
    var url = Uri.parse(Config.path + 'studentprofile.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showstudent',
          'loginid': Config.loginid,
          'parentid': Config.pid
        }));

    if (response.statusCode == 200) {
      final result = studentDataFromJson(response.body);
      setState(() {
        passengers = result.data!;
      });
    } else {}
  }

  @override
  @override
  void initState() {
    super.initState();
    show();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text('Show Student')),
      body: passengers.length != 0
          ? ListView.builder(
              itemCount: passengers.length,
              itemBuilder: (context, index) {
                var name = passengers[index].name![0].toUpperCase().toString();
                return InkWell(
                  onTap: () {
                    gotoPage(
                        context,
                        EarYearHomePage(
                          eyid: widget.eyid,
                          stuid: passengers[index].aid,
                        ));
                  },
                  child: Card(
                    shadowColor: Colors.purple,
                    child: Column(
                      children: [
                        ListTile(
                          leading: CircleAvatar(
                              backgroundColor: bgcolor,
                              radius: 20.r,
                              child: Icon(
                                Icons.man,
                                color: Colors.white,
                              )),
                          title: Text(
                            passengers[index].name!,
                            style: TextStyle(
                                color: Colors.purple, fontSize: 12.sp),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 5.h,
                              ),
                              Text(
                                'Gender : ' + passengers[index].gender!,
                                style: TextStyle(
                                    color: Colors.grey, fontSize: 11.sp),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              })
          : Center(child: Text("No Data")),
    );
  }
}
