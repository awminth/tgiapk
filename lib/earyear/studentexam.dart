import 'dart:convert';
import 'package:carticket/earyear/studentexamdetail.dart';
import 'package:carticket/earyear/studentfeedetail.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/model/exammodel.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:http/http.dart' as http;

class StudentExamPage extends StatefulWidget {
  String? eyid;
  StudentExamPage({Key? key, this.eyid}) : super(key: key);

  @override
  State<StudentExamPage> createState() => _StudentExamPageState();
}

class _StudentExamPageState extends State<StudentExamPage> {
  List<ExamData> passengers = [];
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
          'action': 'showexam',
          'eyid': widget.eyid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
          'pagesize': 10,
          'pagenumber': currentPage
        }));

    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = examDataFromJson(response.body);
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  Future show11(String query) async {
    var url = Uri.parse(Config.path + 'exam.php');

    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showexam1',
          'eyid': widget.eyid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
        }));
    print(response.body);
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = examDataFromJson(response.body);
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
        title: Text("Student Exam"),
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
                      passengers[index].examname![0].toUpperCase().toString();
                  return Card(
                    shadowColor: Colors.purple,
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            gotoPage(
                                context,
                                StudentExamDetailPage(
                                    eyid: widget.eyid!,
                                    examtypeid: passengers[index].examtypeid));
                          },
                          child: ListTile(
                            leading: CircleAvatar(
                                backgroundColor: bgcolor,
                                radius: 20.r,
                                child: Text(
                                  name,
                                  style: TextStyle(color: txtcolor),
                                )),
                            title: Text(
                              'Exam Name :' + passengers[index].examname!,
                              style: TextStyle(
                                  color: Colors.purple, fontSize: 13.sp),
                            ),
                            subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  Text(
                                    'Grade : ' + passengers[index].gname!,
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 12.sp),
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                  Text(
                                    'Subjects : ' +
                                        passengers[index].countexam!,
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 12.sp),
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                  Text(
                                    'Total PayMarks : ' +
                                        formatnumber(passengers[index].summark),
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 12.sp),
                                  ),
                                  SizedBox(
                                    height: 10.h,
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
