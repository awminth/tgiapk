import 'dart:convert';

import 'package:carticket/config.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/model/chatmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class MessagePage extends StatefulWidget {
  MessagePage({Key? key}) : super(key: key);

  _MessagePageState createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  final _formKey = GlobalKey<FormState>();
  final msg = TextEditingController();
  List<ChatData> passengers = [];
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

    var url = Uri.parse(Config.path + 'message.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'show',
          'loginid': Config.loginid,
          'userid': Config.pid,
          'pagesize': size,
          'pagenumber': currentPage
        }));

    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = chatDataFromJson(response.body);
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

  int size = 50;

  Future<bool> show1() async {
    var url = Uri.parse(Config.path + 'message.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'show',
          'loginid': Config.loginid,
          'userid': Config.pid,
          'pagesize': size,
          'pagenumber': currentPage
        }));

    if (response.statusCode == 200) {
      var jsonbody = response.body;

      final result = chatDataFromJson(response.body);

      passengers = result.data!;

      return true;
    } else {
      return false;
    }
  }

  Future sendMessage() async {
    var url = Uri.parse(Config.path + 'message.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'save',
          'userid': Config.pid,
          'message': msg.text,
          'loginid': Config.loginid
        }));

    if (response.body == 'success') {
    } else if (response.body == 'exist') {
    } else {}

    setState(() {
      msg.text = "";
    });
  }

  Future deleteMsg() async {
    var url = Uri.parse(Config.path + 'message.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'alldelete',
          'userid': Config.pid,
          'loginid': Config.loginid
        }));

    if (response.body == 'success') {
    } else if (response.body == 'exist') {
    } else {}

    setState(() {
      show('', true);
    });
  }

  Future singledeletemsg(id) async {
    var url = Uri.parse(Config.path + 'message.php');
    var response = await http.post(url,
        body: jsonEncode({
          'action': 'onedelete',
          'userid': Config.pid,
          'loginid': Config.loginid,
          'aid': id
        }));

    if (response.body == 'success') {
    } else if (response.body == 'exist') {
    } else {}

    closeModel(context);

    setState(() {
      show('', true);
    });
  }

  Future copymsg(msg) async {
    Clipboard.setData(ClipboardData(text: msg));
    closeModel(context);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    updateactive(1);
    setState(() {
      show('', true);
    });
  }

  Widget build(BuildContext context) {
    setState(() {
      show('', true);
    });
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        flexibleSpace: SafeArea(
          child: Container(
            padding: EdgeInsets.only(right: 16),
            child: Row(
              children: <Widget>[
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                  ),
                ),
                SizedBox(
                  width: 2,
                ),
                CircleAvatar(
                  child: Icon(Icons.notifications_active),
                  maxRadius: 20,
                ),
                SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        Config.name,
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: 6,
                      ),
                      Text(
                        "Online",
                        style: TextStyle(
                            color: Colors.grey.shade600, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton(
                  icon: Icon(Icons.settings, color: bgcolor),
                  itemBuilder: (context) {
                    return [
                      PopupMenuItem<int>(
                        value: 0,
                        child: Text("Reload"),
                      ),
                      PopupMenuItem<int>(
                        value: 1,
                        child: Text("All Delete Msg"),
                      ),
                    ];
                  },
                  onSelected: (value) {
                    if (value == 0) {
                      setState(() {
                        size += 50;
                        show('', true);
                      });
                    } else if (value == 1) {
                      deleteMsg();
                    }
                  },
                )
              ],
            ),
          ),
        ),
      ),
      body: Stack(
        children: <Widget>[
          SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                  itemCount: passengers.length,
                  shrinkWrap: true,
                  padding:
                      EdgeInsets.only(left: 14, right: 14, top: 5, bottom: 5),
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.only(
                          left: 16, right: 16, top: 2, bottom: 2),
                      child: Align(
                        alignment: (passengers[index].messagetype == "receiver"
                            ? Alignment.topLeft
                            : Alignment.topRight),
                        child: InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  content: Text(passengers[index].message!),
                                  actions: [
                                    TextButton(
                                        onPressed: () {
                                          copymsg(passengers[index].message);
                                        },
                                        child: Text('Copy')),
                                    TextButton(
                                        onPressed: () {
                                          singledeletemsg(
                                              passengers[index].aid);
                                        },
                                        child: Text('Delete'))
                                  ],
                                );
                                ;
                              },
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color:
                                  (passengers[index].messagetype == "receiver"
                                      ? Colors.grey.shade200
                                      : Colors.blue[200]),
                            ),
                            padding: EdgeInsets.all(16),
                            child: Text(
                              passengers[index].message!,
                              style: TextStyle(fontSize: 15),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(
                  height: 100,
                )
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Container(
              padding: EdgeInsets.only(left: 10, bottom: 10, top: 10),
              height: 60,
              width: double.infinity,
              color: Colors.white,
              child: Row(
                children: <Widget>[
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: bgcolor,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(
                        Icons.message,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Expanded(
                    child: TextField(
                      controller: msg,
                      decoration: InputDecoration(
                          hintText: "Write message...",
                          hintStyle: TextStyle(color: Colors.black54),
                          border: InputBorder.none),
                    ),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  FloatingActionButton(
                    onPressed: () {
                      sendMessage();
                    },
                    child: Icon(
                      Icons.send,
                      color: Colors.white,
                      size: 18,
                    ),
                    backgroundColor: bgcolor,
                    elevation: 0,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
