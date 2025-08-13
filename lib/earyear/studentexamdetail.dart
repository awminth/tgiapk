import 'dart:convert';
import 'package:carticket/model/examdetailmodel.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/model/exammodel.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:http/http.dart' as http;

class StudentExamDetailPage extends StatefulWidget {
  String? eyid, examtypeid;
  StudentExamDetailPage({Key? key, this.eyid, this.examtypeid})
      : super(key: key);

  @override
  State<StudentExamDetailPage> createState() => _StudentExamDetailPageState();
}

class _StudentExamDetailPageState extends State<StudentExamDetailPage> {
  List<ExamDetailData> passengers = [];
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

    var url = Uri.parse(Config.path + 'exam.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showexamdetail',
          'eyid': widget.eyid,
          'examtypeid': widget.examtypeid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
          'pagesize': 10,
          'pagenumber': currentPage
        }));

    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = examdetailDataFromJson(response.body);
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
    var url = Uri.parse(Config.path + 'exam.php');

    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showexamdetail1',
          'eyid': widget.eyid,
          'examtypeid': widget.examtypeid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
        }));
    print(response.body);
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = examdetailDataFromJson(response.body);
      setState(() {
        passengers = result.data!
            .where((element) =>
                element.examtypeid!.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("Student Exam Detail"),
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
                      .subjectname![0]
                      .toUpperCase()
                      .toString();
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
                              'Subject Name :' + passengers[index].subjectname!,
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
                                    'Get Mark : ' + passengers[index].getmark!,
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 12.sp),
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                  Text(
                                    'Result : ' + passengers[index].result!,
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 12.sp),
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                ]),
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
