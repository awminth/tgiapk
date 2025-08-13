import 'package:carticket/config.dart';
import 'package:carticket/earyear/showday.dart';
import 'package:carticket/earyear/studentactivity.dart';
import 'package:carticket/earyear/studentattendance.dart';
import 'package:carticket/earyear/studentexam.dart';
import 'package:carticket/earyear/studentfee.dart';
import 'package:carticket/earyear/studentshowattendance.dart';
import 'package:carticket/earyear/studenttimetable.dart';
import 'package:carticket/general/widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EarYearHomePage extends StatefulWidget {
  String? eyid, stuid;
  EarYearHomePage({Key? key, this.eyid, this.stuid}) : super(key: key);

  @override
  State<EarYearHomePage> createState() => _EarYearHomePageState();
}

class _EarYearHomePageState extends State<EarYearHomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      Config.studentid = widget.stuid!;
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("EAR MS"),
        centerTitle: true,
      ),
      body: ListView(children: [
        Padding(
          padding: EdgeInsets.all(8.w),
          child: Row(
            children: [
              Expanded(
                child: Container(
                    height: 130.h,
                    child: InkWell(
                      onTap: () {
                        gotoPage(context, StudentFeePage(eyid: widget.eyid!));
                      },
                      child: Card(
                        child: Padding(
                          padding: EdgeInsets.all(8.w),
                          child: Column(
                            children: [
                              Icon(
                                Icons.sell,
                                size: 70.sp,
                                color: bgcolor,
                              ),
                              Text(
                                "Student Fee",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 12.sp),
                              )
                            ],
                          ),
                        ),
                      ),
                    )),
                flex: 40,
              ),
              Expanded(
                child: Container(
                    height: 130.h,
                    child: InkWell(
                      onTap: () {
                        gotoPage(context, StudentExamPage(eyid: widget.eyid!));
                      },
                      child: Card(
                        child: Padding(
                          padding: EdgeInsets.all(8.w),
                          child: Column(
                            children: [
                              Icon(
                                Icons.book_online,
                                size: 70.sp,
                                color: bgcolor,
                              ),
                              Text(
                                "Exam",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 12.sp),
                              )
                            ],
                          ),
                        ),
                      ),
                    )),
                flex: 40,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(8.w),
          child: Row(
            children: [
              Expanded(
                child: Container(
                    height: 130.h,
                    child: InkWell(
                      onTap: () {
                        gotoPage(
                            context,
                            StudentActivityPage(
                              eyid: widget.eyid!,
                            ));
                      },
                      child: Card(
                        child: Padding(
                          padding: EdgeInsets.all(8.w),
                          child: Column(
                            children: [
                              Icon(
                                Icons.supervised_user_circle,
                                size: 70.sp,
                                color: bgcolor,
                              ),
                              Text(
                                "Activity",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 12.sp),
                              )
                            ],
                          ),
                        ),
                      ),
                    )),
                flex: 40,
              ),
              Expanded(
                child: Container(
                    height: 130.h,
                    child: InkWell(
                      child: InkWell(
                        onTap: () {
                          gotoPage(
                              context,
                              ShowDayPage(
                                eyid: widget.eyid!,
                              ));
                        },
                        child: Card(
                          child: Padding(
                            padding: EdgeInsets.all(8.w),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.history,
                                  size: 70.sp,
                                  color: bgcolor,
                                ),
                                Text(
                                  "Time Table",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 12.sp),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    )),
                flex: 40,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(8.w),
          child: Row(
            children: [
              Expanded(
                child: Container(
                    height: 150.h,
                    child: InkWell(
                      onTap: () {
                        gotoPage(
                            context,
                            AttendanceShowPage(
                              eyid: widget.eyid!,
                            ));
                      },
                      child: Card(
                        child: Padding(
                          padding: EdgeInsets.all(8.w),
                          child: Column(
                            children: [
                              Icon(
                                Icons.money_off,
                                size: 70.sp,
                                color: bgcolor,
                              ),
                              Text(
                                "Attendance",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 12.sp),
                              )
                            ],
                          ),
                        ),
                      ),
                    )),
                flex: 40,
              ),
            ],
          ),
        ),
      ]),
    );
  }
}
