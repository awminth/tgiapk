import 'dart:convert';
import 'package:carticket/general/widget.dart';
import 'package:carticket/model/logmodel.dart';
import 'package:http/http.dart' as http;
import 'package:carticket/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class LogPage extends StatefulWidget {
  const LogPage({Key? key}) : super(key: key);

  @override
  State<LogPage> createState() => _LogPageState();
}

class _LogPageState extends State<LogPage> {
  @override
  List<LogData> passengers = [];
  final TextEditingController dateinput = TextEditingController();
  int currentPage = 1;
  int? totalPages;
  final RefreshController refreshController =
      RefreshController(initialRefresh: true);
  final TextEditingController name = TextEditingController();
  GlobalKey<FormState> _formkey = GlobalKey();

  Future<bool> show(String query, bool isRefresh) async {
    if (isRefresh) {
      currentPage = 1;
    } else {
      if (currentPage >= totalPages!) {
        refreshController.loadNoData();
        return false;
      }
    }

    var url = Uri.parse(Config.path + 'login.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showlog',
          'aid': Config.pid,
          'pagesize': 10,
          'pagenumber': currentPage
        }));
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = logDataFromJson(response.body);
      setState(() {
        if (isRefresh) {
          passengers = result.data!
              .where((element) =>
                  element.date!.toLowerCase().contains(query.toLowerCase()) ||
                  element.description!
                      .toLowerCase()
                      .contains(query.toLowerCase()))
              .toList();
        } else {
          passengers.addAll(result.data!);
        }

        currentPage++;

        totalPages = result.total;
      });

      return true;
    } else {
      return false;
    }
  }

  Future<List<LogData>> show11(String query) async {
    var url = Uri.parse(Config.path + 'login.php');
    var response = await http.post(url,
        body: jsonEncode({'action': 'showlog1', 'aid': Config.pid}));
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = logDataFromJson(response.body);
      setState(() {
        passengers = result.data!
            .where((element) =>
                element.username!.toLowerCase().contains(query.toLowerCase()) ||
                element.description!
                    .toLowerCase()
                    .contains(query.toLowerCase()))
            .toList();
      });
    } else {}

    return passengers;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    show('', true);
  }

  bool isSearching = false;
  String searchString = "";

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: !isSearching
            ? Text('Log မှတ်တမ်း')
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
        // : TextField(
        //     autofocus: true,
        //     readOnly: true,
        //     controller: dateinput,
        //     style: TextStyle(color: Colors.white),
        //     onTap: () async {
        //       var datedt = await showDatePicker(
        //           context: context,
        //           initialDate: DateTime.now(),
        //           firstDate: DateTime(1900),
        //           lastDate: DateTime(2100));
        //       if (datedt == null) return;
        //       dateinput.text = datedt.toString().substring(0, 10);
        //       show11(dateinput.text);
        //     },
        //     //onChanged: (value) => show11(value),
        //     decoration: InputDecoration(
        //         icon: Icon(
        //           Icons.date_range,
        //           color: Colors.white,
        //         ),
        //         hintText: "Search by Date",
        //         hintStyle: TextStyle(color: Colors.white54)),
        //   ),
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
                      dateinput.clear();
                    });
                  },
                  icon: Icon(Icons.search)),
          // PopupMenuButton(itemBuilder: (context) {
          //   return [
          //     PopupMenuItem<int>(
          //       value: 0,
          //       child: Text("Print Voucher"),
          //     ),
          //     PopupMenuItem<int>(
          //       value: 1,
          //       child: Text("Print To Kitchen"),
          //     ),
          //   ];
          // }, onSelected: (value) {
          //   if (value == 0) {
          //     if (passengers.length <= 0) {
          //       showAlertDialog(context, "Information", "No Data");
          //     } else {
          //       // Navigator.push(
          //       //     context,
          //       //     MaterialPageRoute(
          //       //         builder: (context) => PrintVoucherDart(vno: widget.vno),
          //       //         fullscreenDialog: true));
          //     }
          //   } else if (value == 1) {}
          // }),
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
                  return Card(
                    shadowColor: Colors.purple,
                    child: Column(
                      children: [
                        ListTile(
                          leading: CircleAvatar(
                            backgroundColor: bgcolor,
                            child: Icon(
                              Icons.history,
                              color: txtcolor,
                            ),
                          ),
                          title: Text(
                            passengers[index].description!,
                            style:
                                TextStyle(color: Colors.purple, fontSize: 14),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 5,
                              ),
                              Text(
                                'UserName: ' + passengers[index].username!,
                                style: TextStyle(
                                    color: Colors.black, fontSize: 12),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Text(
                                'Date:' + passengers[index].date!,
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 12),
                              ),
                            ],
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
