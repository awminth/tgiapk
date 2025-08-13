import 'package:carticket/earyear/studenttimetable.dart';
import 'package:carticket/general/widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShowDayPage extends StatefulWidget {
  String? eyid;
  ShowDayPage({Key? key, this.eyid}) : super(key: key);

  _ShowDayPageState createState() => _ShowDayPageState();
}

class _ShowDayPageState extends State<ShowDayPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text('Show Day')),
        body: Padding(
          padding: EdgeInsets.all(8.w),
          child: ListView(
            children: [
              InkWell(
                onTap: () {
                  gotoPage(context,
                      StudentTimeTablePage(eyid: widget.eyid!, day: 'MON'));
                },
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(radius: 20.r, child: Text('M')),
                    title: Text(
                      "Mon",
                      style: TextStyle(fontSize: 13.sp),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  gotoPage(context,
                      StudentTimeTablePage(eyid: widget.eyid!, day: 'TUE'));
                },
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(radius: 20.r, child: Text('T')),
                    title: Text(
                      "TUE",
                      style: TextStyle(fontSize: 13.sp),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  gotoPage(context,
                      StudentTimeTablePage(eyid: widget.eyid!, day: 'WED'));
                },
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(radius: 20.r, child: Text('W')),
                    title: Text(
                      "WED",
                      style: TextStyle(fontSize: 13.sp),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  gotoPage(context,
                      StudentTimeTablePage(eyid: widget.eyid!, day: 'THU'));
                },
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(radius: 20.r, child: Text('T')),
                    title: Text(
                      "THU",
                      style: TextStyle(fontSize: 13.sp),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  gotoPage(context,
                      StudentTimeTablePage(eyid: widget.eyid!, day: 'FRI'));
                },
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(radius: 20.r, child: Text('F')),
                    title: Text(
                      "FRI",
                      style: TextStyle(fontSize: 13.sp),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  gotoPage(context,
                      StudentTimeTablePage(eyid: widget.eyid!, day: 'SAT'));
                },
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(radius: 20.r, child: Text('S')),
                    title: Text(
                      "SAT",
                      style: TextStyle(fontSize: 13.sp),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  gotoPage(context,
                      StudentTimeTablePage(eyid: widget.eyid!, day: 'SUN'));
                },
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(radius: 20.r, child: Text('S')),
                    title: Text(
                      "SUN",
                      style: TextStyle(fontSize: 13.sp),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
