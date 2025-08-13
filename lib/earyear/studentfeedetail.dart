import 'dart:convert';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/model/feedetailmodel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pull_to_refresh/pull_to_refresh.dart';

class StudentFeeDetailPage extends StatefulWidget {
  String? feevno;
  StudentFeeDetailPage({this.feevno});

  @override
  State<StudentFeeDetailPage> createState() => _StudentFeeDetailPageState();
}

class _StudentFeeDetailPageState extends State<StudentFeeDetailPage> {
  List<FeeDetailData> passengers = [];
  int currentPage = 1;
  int totalPages = 0;
  String a="";
  String b="";
  String c="";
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
          'action': 'showfeedetail',
          'feevno': widget.feevno,
          'pagesize': 10,
          'pagenumber': currentPage
        }));

    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = feedetailDataFromJson(response.body);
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
        body:
            jsonEncode({'action': 'showfeedetail1', 'feevno': widget.feevno}));
    print(response.body);
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = feedetailDataFromJson(response.body);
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
        title: Text("Student Fee Detail"),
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
                  var name =
                      passengers[index].payuser![0].toUpperCase().toString();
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
                              'Pay User :' + passengers[index].payuser!,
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
                                  'Voucher Number : ' + passengers[index].vno!,
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 11.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'Total Amt : ' +
                                      formatnumber(passengers[index].totalamt),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'Cash : ' +
                                      formatnumber(passengers[index].cash),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'MobilePay : ' +
                                      formatnumber(passengers[index].mobile),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'Total Pay : ' +
                                      formatnumber(passengers[index].totalamt),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'Pay Name : ' + (passengers[index].payname ?? 'Not Filled'),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 11.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'Receive Name : ' + (passengers[index].receivename ?? "Not Filled"),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 11.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'For Month(Payment) : ' + (passengers[index].payformonth ?? 'Not Filled'),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 11.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'Pay Date : ' + passengers[index].paydate!,
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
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
