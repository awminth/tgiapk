import 'dart:convert';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/index1.dart';
import 'package:carticket/model/announcementmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart' as http;
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';

class ParentAnnouncementPage extends StatefulWidget {
  const ParentAnnouncementPage({Key? key}) : super(key: key);

  @override
  State<ParentAnnouncementPage> createState() => _ParentAnnouncementPageState();
}

class _ParentAnnouncementPageState extends State<ParentAnnouncementPage> {
  List<AnnouncementData> passengers = [];
  int currentPage = 1;
  int totalPages = 0;
  String downloadlink = "";
  String filename = "";
  double? _progress;
  List<double?> _progressList = [];
  final RefreshController refreshController =
      RefreshController(initialRefresh: true);
  final TextEditingController name = TextEditingController();
  GlobalKey<FormState> _formkey = GlobalKey();

  String _selecteddivision = '0';

  Future<bool> show(String query, bool isRefresh) async {
    if (isRefresh) {
      currentPage = 1;
    } else {
      if (currentPage >= totalPages) {
        refreshController.loadNoData();
        return false;
      }
    }

    var url = Uri.parse(Config.path + 'announcement.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showannounce',
          'loginid': Config.loginid,
          'parentuserid': Config.pid,
          'pagesize': 10,
          'pagenumber': currentPage
        }));
    print(response.body);
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = announcementDataFromJson(response.body);
      setState(() {
        if (isRefresh) {
          passengers = result.data!
              .where((element) =>
                  element.desc!.toLowerCase().contains(query.toLowerCase()))
              .toList();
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
    var url = Uri.parse(Config.path + 'announcement.php');

    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showannounce1',
          'loginid': Config.loginid,
          'parentuserid': Config.pid
        }));
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = announcementDataFromJson(response.body);
      setState(() {
        passengers = result.data!
            .where((element) =>
                element.desc!.toLowerCase().contains(query.toLowerCase()) ||
                element.parentuserid!
                    .toLowerCase()
                    .contains(query.toLowerCase()))
            .toList();
      });
    } else {}
  }

  Future showdaterange(String start, String end) async {
    var url = Uri.parse(Config.path + 'announcement.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showparentannouncewithdate',
          'startdate': start,
          'enddate': end,
          'parentuserid': Config.pid,
          'loginid': Config.loginid
        }));
    print(response.body);
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = announcementDataFromJson(response.body);
      setState(() {
        passengers = result.data!;
      });
    } else {}
  }

  DateTimeRange dateRange = DateTimeRange(
    start: DateTime.now(),
    end: DateTime.now().add(const Duration(days: 7)),
  );

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    show('', true);
  }

  bool isSearching = false;
  String searchString = "";

  Widget build(BuildContext context) {
    // show('', true);
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => IndexDart1()),
        );
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          centerTitle: true,
          title: !isSearching
              ? Text('Parent Announcements')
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
            IconButton(
                onPressed: () {
                  showInformationDialogByDate(context);
                },
                icon: Icon(Icons.date_range))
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
                                'Title: '+passengers[index].desc!,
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
                                    'Student Name :' +
                                        passengers[index].studentname!,
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 12.sp),
                                  ),
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  passengers[index].file!=""?
                                  Column(
                                    children: [
                                      Text(
                                        'File :' +
                                            passengers[index].file!,
                                        style: TextStyle(
                                            color: Colors.black, fontSize: 12.sp),
                                      ),
                                      Container(
                                        margin:  const EdgeInsets.only(left: 0.0),
                                        child: 
                                        _progressList[index]!=null?const CircularProgressIndicator(): ElevatedButton(onPressed: () async{
                                          downloadlink = "https://sismyingyan.com/upload/announcement/"+passengers[index].file!;
                                          filename = passengers[index].file!;
                                          await FileDownloader.downloadFile(
                                          url: downloadlink,
                                          onProgress: (name,progress){
                                            setState(() {
                                              _progressList[index] = progress;
                                            });
                                          },
                                          onDownloadCompleted: (value){
                                            print("path: $value");
                                            setState(() {
                                              _progressList[index] = null;
                                            });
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
                                        }, 
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.green,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20), // Change the border radius here, e.g., to 20
                                          ),
                                        ),
                                        child: Text("Download",
                                        style: TextStyle(fontSize: 15,color: Colors.white),)),
                                      ),
                                     ],
                                  ):
                                  Text(
                                        'File :' +
                                            passengers[index].file!,
                                        style: TextStyle(
                                            color: Colors.black, fontSize: 12.sp),
                                      ),
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  Text(
                                    'Date : ' + passengers[index].date!,
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 11.sp),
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
      ),
    );
  }

  Future<void> showInformationDialogByDate(BuildContext context) async {
    final start = dateRange.start;
    final end = dateRange.end;
    return await showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setState) {
            return AlertDialog(
              title: Text("SEARCH BY DATE"),
              content: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    child: ElevatedButton(
                      child: Text(
                        '${start.year}/${start.month}/${start.day}',
                      ),
                      onPressed: () {
                        pickDateRange();
                      },
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 15),
                    child: ElevatedButton(
                      child: Text(
                        '${end.year}/${end.month}/${end.day}',
                      ),
                      onPressed: () {
                        pickDateRange();
                      },
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                    onPressed: () {
                      var stdate = dateRange.start.year.toString() +
                          "-" +
                          dateRange.start.month.toString() +
                          "-" +
                          dateRange.start.day.toString();
                      var enddate = dateRange.end.year.toString() +
                          "-" +
                          dateRange.end.month.toString() +
                          "-" +
                          dateRange.end.day.toString();
                      print(stdate);

                      Navigator.pop(context, false);
                      showdaterange(stdate, enddate);
                    },
                    child: Text("Search"))
              ],
            );
          });
        });
  }

  Future pickDateRange() async {
    DateTimeRange? newDateRange = await showDateRangePicker(
      context: context,
      initialDateRange: dateRange,
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
    );
    setState(() {
      dateRange = newDateRange ?? dateRange;
    });
  }
}
