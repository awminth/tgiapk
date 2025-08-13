import 'dart:convert';
import 'package:carticket/earyear/studentfeedetail.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/model/feemodel.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:http/http.dart' as http;

class StudentFeePage extends StatefulWidget {
  String? eyid;
  StudentFeePage({Key? key, this.eyid}) : super(key: key);

  @override
  State<StudentFeePage> createState() => _StudentFeePageState();
}

class _StudentFeePageState extends State<StudentFeePage> {
  List<FeeData> passengers = [];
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

    var url = Uri.parse(Config.path + 'fee.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showfee',
          'eyid': widget.eyid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
          'pagesize': 10,
          'pagenumber': currentPage
        }));

    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = feeDataFromJson(response.body);
      setState(() {
        if (isRefresh) {
          passengers = result.data!
              .where((element) => element.mobilermk!
                  .toLowerCase()
                  .contains(query.toLowerCase()))
              .toList();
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
    var url = Uri.parse(Config.path + 'fee.php');

    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showfee1',
          'eyid': widget.eyid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
        }));
    print(response.body);
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = feeDataFromJson(response.body);
      setState(() {
        passengers = result.data!
            .where((element) =>
                element.mobilermk!.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("Student Fee"),
        centerTitle: true,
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
                  var name = passengers[index]
                      .studentname![0]
                      .toUpperCase()
                      .toString();
                  return Card(
                    shadowColor: Colors.purple,
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            gotoPage(
                                context,
                                StudentFeeDetailPage(
                                  feevno: passengers[index].vno,
                                ));
                          },
                          child: ListTile(
                            leading: CircleAvatar(
                                backgroundColor: bgcolor,
                                radius: 20.r,
                                child: Icon(Icons.money_off_csred)),
                            title: Text(
                              'Student Name :' + passengers[index].studentname!,
                              style: TextStyle(
                                  color: Colors.purple, fontSize: 14.sp),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 10.h,
                                ),
                                Text(
                                  'Student ID : ' + passengers[index].studentid!,
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Text(
                                  'Grade : ' + passengers[index].gname!,
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Text(
                                  'Fee VNO : ' + passengers[index].vno!,
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Text(
                                  'Total Amount : ' +
                                      formatnumber(passengers[index].total),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Text(
                                  'Pay Amount : ' +
                                      formatnumber(passengers[index].totalpay),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Text(
                                  'Remain Amount : ' +
                                      formatnumber(passengers[index].remain),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Text(
                                  'Remark : ' + (passengers[index].remark ?? 'Not Filled'),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Text(
                                  'Pay Date : ' + passengers[index].paydate!,
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                              ],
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
