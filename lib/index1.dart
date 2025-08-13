import 'package:carticket/account/home.dart';
import 'package:carticket/account/login.dart';
import 'package:carticket/config.dart';
import 'package:carticket/drawer/allannouncement.dart';
import 'package:carticket/drawer/changepassword.dart';
import 'package:carticket/drawer/parentannouncement.dart';
import 'package:carticket/drawer/showstudent.dart';
import 'package:carticket/drawer/studentprofile.dart';
import 'package:carticket/general/widget.dart';
import 'package:carticket/log.dart';
import 'package:carticket/other/contactus.dart';
import 'package:carticket/other/language.dart';
import 'package:carticket/setting/setting.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carticket/message/message.dart';

class IndexDart1 extends StatefulWidget {
  IndexDart1({Key? key}) : super(key: key);

  _IndexDart1State createState() => _IndexDart1State();
}

class _IndexDart1State extends State<IndexDart1> {
  int _selectedIndex = 0;
  static const List<Widget> _widgetOptions = <Widget>[
    // GatePage(),
    HomePage(),
    SettingPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  confrimDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Question?'),
          content: Text("အသုံးပြုနေသော App မှထွက်မည် ?"),
          actions: <Widget>[
            TextButton(
              child: Text("YES"),
              onPressed: () {
                Navigator.of(context).pop();
                logoutFun();
              },
            ),
            TextButton(
              child: Text("NO"),
              onPressed: () {
                //Put your code here which you want to execute on No button click.
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text("CANCEL"),
              onPressed: () {
                //Put your code here which you want to execute on Cancel button click.
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void logoutFun() async {
    if (Config.pid != null) {
      updateactive(0);
      savelog(Config.name + " သည် Phone ဖြင့် Logout လုပ်သွာသည်");

      final SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      sharedPreferences.remove('aid');
      sharedPreferences.remove("password");
      sharedPreferences.remove("message");
      sharedPreferences.remove("loginid");
      sharedPreferences.remove("studentid");
      setState(() {
        Config.pid = "";
        Config.psw = "";
        Config.name = "";
        Config.email = "";
        Config.loginid = "";
        Config.studentid = "";
      });
      showSnackBar(context, "Logout Successful");
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => LoginDart()));
    } else {
      showAlertDialog(context, "Alert", "Please First Login");
    }
  }

  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_selectedIndex == 0) {
          showAlertDialog(
              context, "info", "ကျေးဇူးပြုပြီး Logout အရင်လုပ်ပေးပါ");
          return false;
        } else if (_selectedIndex == 1) {
          _onItemTapped(0);
          return false;
        } else if (_selectedIndex == 2) {
          _onItemTapped(1);
          return false;
        }
        return false;
      },
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            updateactive(1);
            gotoPage(context, MessagePage());
          },
          child: Icon(Icons.chat),
        ),
        drawer: Drawer(
          width: 250.w,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: bgcolor,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'TGI Education Group',
                      style: TextStyle(color: Colors.white, fontSize: 14.sp),
                    ),
                    SizedBox(height: 10,),
                    InkWell(
                      onTap: () {
                        _onItemTapped(0);
                        Navigator.pop(context);
                      },
                      child: SizedBox(
                        height: 85.r,
                        width: 85.r,
                        child: ClipOval(
                          child: Image.asset(
                            "assets/tgi.jpg",
                              width: 100.r,
                            height: 100.r,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Icon(
                  Icons.home,
                  color: bgcolor,
                ),
                title: Text(
                  "Home",
                  style: TextStyle(fontSize: 14.sp),
                ),
                onTap: () {
                  _onItemTapped(0);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.usb_off_rounded,
                  color: bgcolor,
                ),
                title: Text(
                  'EAR',
                  style: TextStyle(fontSize: 14.sp),
                ),
                onTap: () {
                  _onItemTapped(0);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.people,
                  color: bgcolor,
                ),
                title: Text(
                  'Student Profile',
                  style: TextStyle(fontSize: 14.sp),
                ),
                onTap: () {
                  _onItemTapped(0);
                  Navigator.pop(context);
                  gotoPage(context, ShowStudentPage());
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.announcement,
                  color: bgcolor,
                ),
                title: Text(
                  'All Announcements',
                  style: TextStyle(fontSize: 14.sp),
                ),
                onTap: () {
                  _onItemTapped(0);
                  Navigator.pop(context);
                  gotoPage(context, AllAnnouncementPage());
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.announcement,
                  color: bgcolor,
                ),
                title: Text(
                  'Parent Announcements',
                  style: TextStyle(fontSize: 14.sp),
                ),
                onTap: () {
                  _onItemTapped(0);
                  Navigator.pop(context);
                  gotoPage(context, ParentAnnouncementPage());
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.message,
                  color: bgcolor,
                ),
                title: Text(
                  'Chat Message',
                  style: TextStyle(fontSize: 14.sp),
                ),
                onTap: () {
                  _onItemTapped(0);
                  Navigator.pop(context);
                  gotoPage(context, MessagePage());
                },
              ),
              Divider(
                thickness: 1,
              ),
              ListTile(
                leading: Icon(
                  Icons.lock,
                  color: bgcolor,
                ),
                title: Text(
                  'Change Password',
                  style: TextStyle(fontSize: 14.sp),
                ),
                onTap: () {
                  _onItemTapped(0);
                  Navigator.pop(context);
                  gotoPage(context, ChangePasswordPage());
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.message,
                  color: bgcolor,
                ),
                title: Text(
                  'Contact Us',
                  style: TextStyle(fontSize: 14.sp),
                ),
                onTap: () {
                  _onItemTapped(0);
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ContactUsDart()),
                  );
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.logout,
                  color: bgcolor,
                ),
                title: Text(
                  'Log Out',
                  style: TextStyle(fontSize: 14.sp),
                ),
                onTap: () {
                  // _onItemTapped(2);
                  Navigator.pop(context);
                  confrimDialog(context);
                },
              ),
            ],
          ),
        ),
        appBar: AppBar(
          title: Text(
            'TGI Education Group',
            style: TextStyle(fontSize: 16.sp),
          ),
          backgroundColor: bgcolor,
          centerTitle: true,
          actions: [
            IconButton(
                onPressed: () {
                  confrimDialog(context);
                },
                icon: Icon(
                  Icons.logout,
                  color: Colors.white,
                ))
          ],
        ),
        body: Center(
          child: _widgetOptions.elementAt(_selectedIndex),
        ),
        bottomNavigationBar: BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: 'Settings',
              ),
            ],
            type: BottomNavigationBarType.fixed,
            currentIndex: _selectedIndex,
            selectedItemColor: bgcolor,
            iconSize: 40.w,
            onTap: _onItemTapped,
            elevation: 5),
      ),
    );
  }
}
