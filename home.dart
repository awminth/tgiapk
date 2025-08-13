import 'dart:convert';

import 'package:carticket/account/earyearhome.dart';
import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/log.dart';
import 'package:carticket/model/earyearmodel.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  List<EarYearData> passengers = [];
  int currentPage = 1;
  int? totalPages;
  final RefreshController refreshController =
      RefreshController(initialRefresh: true);
  Future getSession() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    var obtainaid = sharedPreferences.getString('aid');
    var message = sharedPreferences.getString('message');
    var password = sharedPreferences.getString('password');
    var loginid = sharedPreferences.getString('loginid');
    var studentid = sharedPreferences.getString('studentid');
    setState(() {
      Config.pid = obtainaid!;
      Config.msg = message!;
      Config.psw = password!;
      Config.loginid = loginid!;
      Config.studentid = studentid!;
    });
  }

  Future<bool> show(String query, bool isRefresh) async {
    if (isRefresh) {
      currentPage = 1;
    } else {
      if (currentPage >= totalPages!) {
        refreshController.loadNoData();
        return false;
      }
    }

    var url = Uri.parse(Config.path + 'earyear.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'showearyear',
          'pagesize': 10,
          'pagenumber': currentPage
        }));

    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = earyearDataFromJson(response.body);
      setState(() {
        if (isRefresh) {
          passengers = result.data!
              .where((element) =>
                  element.name!.toLowerCase().contains(query.toLowerCase()))
              .toList();
        } else {
          passengers.addAll(result.data!);
          // datefordisplay = passengers;
        }

        currentPage++;

        totalPages = result.total;
      });

      return true;
    } else {
      return false;
    }
  }

  Future show11(String query) async {
    var url = Uri.parse(Config.path + 'earyear.php');

    var response =
        await http.post(url, body: jsonEncode({'action': 'showearyear1'}));
    print(response.body);
    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = earyearDataFromJson(response.body);
      setState(() {
        passengers = result.data!
            .where((element) =>
                element.name!.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    } else {}
  }

  void initState() {
    super.initState();
    getSession();
  }

  Widget build(BuildContext context) {
    return SmartRefresher(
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
                var name = passengers[index].name![0].toUpperCase().toString();
                return Card(
                  shadowColor: Colors.purple,
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () {
                          gotoPage(context,
                              EarYearHomePage(eyid: passengers[index].aid));
                        },
                        child: ListTile(
                          leading: CircleAvatar(
                              backgroundColor: bgcolor,
                              radius: 20.0,
                              child: Text(
                                name,
                                style: TextStyle(color: txtcolor),
                              )),
                          trailing: PopupMenuButton(itemBuilder: (context) {
                            return [
                              PopupMenuItem<int>(
                                value: 0,
                                child: Text(
                                  "ပြင်",
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                              PopupMenuItem<int>(
                                value: 1,
                                child: Text(
                                  "ဖျက်",
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ];
                          }, onSelected: (value) {
                            if (value == 0) {
                            } else if (value == 1) {}
                          }),
                          title: Text(
                            passengers[index].name!,
                            style:
                                TextStyle(color: Colors.purple, fontSize: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              })
          : Center(child: Text("No Data")),
    );
  }
}
