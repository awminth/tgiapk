import 'dart:convert';
import 'package:carticket/earyear/attendancefinance.dart';
import 'package:carticket/model/studentattendancemodel.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/model/activitymodel.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:http/http.dart' as http;

class StudentAttendencePage extends StatefulWidget {
  String? eyid, month;
  StudentAttendencePage({Key? key, this.eyid, this.month}) : super(key: key);

  @override
  State<StudentAttendencePage> createState() => _StudentAttendencePageState();
}

class _StudentAttendencePageState extends State<StudentAttendencePage> {
  List<AttendanceData> passengers = [];
  int currentPage = 1;
  int totalPages = 0;
  final RefreshController refreshController =
      RefreshController(initialRefresh: true);
  Future<bool> show(String query, bool isRefresh) async {
    if (isRefresh) {
      currentPage = 1;
    } else {
      if (currentPage >= totalPages) {
        refreshController.loadNoData();
        return false;
      }
    }

    var url = Uri.parse(Config.path + 'attendence.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showattendance',
          'eyid': widget.eyid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
          'pagesize': 10,
          'pagenumber': currentPage,
          'month': widget.month
        }));
    print(response.body);
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = attendanceDataFromJson(response.body);
      setState(() {
        if (isRefresh) {
          passengers = result.data!;
        } else {
          passengers.addAll(result.data!);
          // datefordisplay = passengers;
        }

        currentPage++;

        totalPages = result.total!;
      });

      return true;
    } else {
      return false;
    }
  }

  Future show11(String query) async {
    var url = Uri.parse(Config.path + 'attendence.php');

    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showattendance1',
          'eyid': widget.eyid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
          'month': widget.month
        }));
    print(response.body);
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = attendanceDataFromJson(response.body);
      setState(() {
        passengers = result.data!
            .where((element) => element.studentname!
                .toLowerCase()
                .contains(query.toLowerCase()))
            .toList();
      });
    } else {}
  }

  bool isSearching = false;
  String searchString = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        icon: Icon(Icons.history),
        label: Text(
          'အနှစ်ချုပ်',
          style: TextStyle(fontSize: 12.sp),
        ),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        onPressed: () {
          gotoPage(
              context,
              AttendanceFinancePage(
                eyid: widget.eyid,
                month: widget.month,
                grade: passengers[0].gradename,
              ));
        },
      ),
      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        title: !isSearching
            ? Text('Student Attendance')
            : TextField(
                autofocus: true,
                onChanged: (value) => show11(value),
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                    icon: Icon(
                      Icons.search,
                      color: Colors.white,
                    ),
                    hintText: "Search..",
                    hintStyle: TextStyle(color: Colors.white54)),
              ),
        actions: [
          isSearching
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      show11('');
                      this.isSearching = false;
                    });
                  },
                  icon: Icon(Icons.cancel))
              : IconButton(
                  onPressed: () {
                    setState(() {
                      this.isSearching = true;
                    });
                  },
                  icon: Icon(Icons.search)),
        ],
      ),
      body: SmartRefresher(
        controller: refreshController,
        enablePullUp: true,
        onRefresh: () async {
          final result = await show('', true);
          if (result) {
            refreshController.refreshCompleted();
          } else {
            refreshController.refreshFailed();
          }
        },
        onLoading: () async {
          final result = await show('', false);
          if (result) {
            refreshController.loadComplete();
          } else {
            refreshController.loadFailed();
          }
        },
        child: passengers.length != 0
            ? ListView.builder(
                itemCount: passengers.length,
                itemBuilder: (context, index) {
                  var name = "A";
                  var name1 = "Absent";
                  if (passengers[index].status == "1") {
                    name = "P";
                    name1 = "Present";
                  }
                  return Card(
                    shadowColor: Colors.purple,
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {},
                          child: ListTile(
                            leading: CircleAvatar(
                                backgroundColor: bgcolor,
                                radius: 20.r,
                                child: Text(
                                  name,
                                  style: TextStyle(color: txtcolor),
                                )),
                            title: Text(
                              passengers[index].studentname!,
                              style: TextStyle(
                                  color: Colors.purple, fontSize: 13.sp),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'Grade : ' + passengers[index].gradename!,
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'Attendance Date : ' +
                                      passengers[index].attendancedate!,
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'P/A : ' + name1,
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                              ],
                            ),
                            trailing: Text(
                              passengers[index].date!,
                              style: TextStyle(
                                  color: Colors.grey, fontSize: 11.sp),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                })
            : Center(child: Text("No Data")),
      ),
    );
  }
}
