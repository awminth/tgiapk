import 'package:carticket/earyear/studentattendance.dart';
import 'package:carticket/general/widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AttendanceShowPage extends StatefulWidget {
  String? eyid;
  AttendanceShowPage({Key? key, this.eyid}) : super(key: key);

  @override
  State<AttendanceShowPage> createState() => _AttendanceShowPageState();
}

class _AttendanceShowPageState extends State<AttendanceShowPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text('Show Month')),
      body: Padding(
        padding: EdgeInsets.all(8.sp),
        child: ListView(children: [
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "01",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('01')),
                title: Text(
                  "Jaunary",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "02",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('02')),
                title: Text(
                  "February",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "03",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('03')),
                title: Text(
                  "March",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "04",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('04')),
                title: Text(
                  "April",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "05",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('05')),
                title: Text(
                  "May",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "06",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('06')),
                title: Text(
                  "June",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "07",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('07')),
                title: Text(
                  "July",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "08",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('08')),
                title: Text(
                  "August",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "09",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('09')),
                title: Text(
                  "September",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "10",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('10')),
                title: Text(
                  "October",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "11",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('11')),
                title: Text(
                  "November",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              gotoPage(
                  context,
                  StudentAttendencePage(
                    eyid: widget.eyid,
                    month: "12",
                  ));
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(radius: 20.r, child: Text('12')),
                title: Text(
                  "December",
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
