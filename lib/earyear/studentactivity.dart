import 'dart:convert';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/model/activitymodel.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_file_downloader/flutter_file_downloader.dart';

class StudentActivityPage extends StatefulWidget {
  String? eyid;
  StudentActivityPage({Key? key, this.eyid}) : super(key: key);

  @override
  State<StudentActivityPage> createState() => _StudentActivityPageState();
}

class _StudentActivityPageState extends State<StudentActivityPage> {
  List<ActivityData> passengers = [];
  int currentPage = 1;
  int totalPages = 0;
  List<double?> _progressList = [];
  String downloadlink = "";
  String filenamedownload = "";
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

    var url = Uri.parse(Config.path + 'activity.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showactivity',
          'eyid': widget.eyid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
          'pagesize': 10,
          'pagenumber': currentPage
        }));

    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = activityDataFromJson(response.body);
      setState(() {
        if (isRefresh) {
          passengers = result.data!;
          _progressList = List<double?>.filled(passengers.length, null); 
        } else {
          passengers.addAll(result.data!);
          _progressList.addAll(List<double?>.filled(result.data!.length, null));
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
    var url = Uri.parse(Config.path + 'activity.php');

    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showactivity1',
          'eyid': widget.eyid,
          'loginid': Config.loginid,
          'studentid': Config.studentid,
        }));
    print(response.body);
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = activityDataFromJson(response.body);
      setState(() {
        passengers = result.data!
            .where((element) =>
                element.desc!.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    } else {}
  }

  bool isSearching = false;
  String searchString = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        title: !isSearching
            ? Text('Student Activity')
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
                  var name =
                      passengers[index].desc![0].toUpperCase().toString();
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
                                  'Grade : ' + passengers[index].gname!,
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'Activity : ' + passengers[index].desc!,
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 12.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  'Year : ' + passengers[index].earyearname!,
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 11.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                passengers[index].filename!=""?
                                  Column(
                                    children: [
                                      Text(
                                        'File :' +
                                            passengers[index].filename!,
                                        style: TextStyle(
                                            color: Colors.black, fontSize: 12.sp),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top:10.0,right: 50.0),
                                        child: Container(
                                          margin:  const EdgeInsets.only(left: 0.0),
                                          child: 
                                          _progressList[index]!=null?const CircularProgressIndicator(): SizedBox(
                                            height: 40,
                                            width: 120,
                                            child: ElevatedButton(onPressed: () async{
                                              downloadlink = "https://tgieducationgroup.com/upload/activity/"+passengers[index].filename!;
                                              filenamedownload = passengers[index].filename!;
                                              FileDownloader.downloadFile(url: downloadlink,
                                              onProgress: (name,progress){
                                                setState(() {
                                                  _progressList[index] = progress;
                                                });
                                              },
                                              onDownloadCompleted: (value) async{
                                                print("path: $value");
                                                setState(() {
                                                   _progressList[index] = null;
                                                   ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(
                                                      content: Container(
                                                        padding: EdgeInsets.all(16),
                                                        height: 90,
                                                        decoration: BoxDecoration(
                                                          color: Colors.blueAccent,
                                                          borderRadius: BorderRadius.all(Radius.circular(20)),
                                                        ),
                                                        child: Column(
                                                          children: [
                                                            Text("Save Successful!",
                                                            style: TextStyle(fontSize: 18, color: Colors.white),),
                                                            Text(value,
                                                            style: TextStyle(
                                                              color: Colors.white,
                                                              fontSize: 12,
                                                            ),)
                                                          ],
                                                        ),
                                                      ))
                                                   );
                                                });
                                                
                                              });
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.green,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10), // Change the border radius here, e.g., to 20
                                              ),
                                            ),
                                            child: Text("Download",
                                            style: TextStyle(fontSize: 15,color: Colors.white),)),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ):
                                  Text(
                                  'File : ' + (passengers[index].earyearname ?? 'Not Filled'),
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 11.sp),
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
