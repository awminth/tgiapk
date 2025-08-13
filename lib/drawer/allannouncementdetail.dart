import 'package:carticket/model/announcementmodel.dart';
import 'package:flutter/material.dart';
import 'package:carticket/drawer/allannouncementdetail.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllAnnouncementDetailPage extends StatefulWidget {
  AnnouncementData announce;
  AllAnnouncementDetailPage(this.announce);

  @override
  State<AllAnnouncementDetailPage> createState() =>
      _AllAnnouncementDetailPageState();
}

class _AllAnnouncementDetailPageState extends State<AllAnnouncementDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("Detail"),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.all(8.sp),
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(8.sp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Description :" + widget.announce.desc!,
                    style:
                        TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Text(
                    "Date :" + widget.announce.date!,
                    style: TextStyle(fontSize: 12.sp),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
