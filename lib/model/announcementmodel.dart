import 'dart:convert';

AnnouncementModel announcementDataFromJson(String str) =>
    AnnouncementModel.fromJson(json.decode(str));

String announcementDataToJson(AnnouncementModel data) =>
    json.encode(data.toJson());

class AnnouncementModel {
  int? total;
  List<AnnouncementData>? data;

  AnnouncementModel({this.total, this.data});

  AnnouncementModel.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    if (json['data'] != null) {
      data = <AnnouncementData>[];
      json['data'].forEach((v) {
        data!.add(new AnnouncementData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AnnouncementData {
  String? aid;
  String? loginid;
  String? desc;
  String? file;
  String? date;
  String? parentuserid;
  String? studentname;

  AnnouncementData({
    this.aid,
    this.loginid,
    this.desc,
    this.file,
    this.date,
    this.parentuserid,
    this.studentname,
  });

  AnnouncementData.fromJson(Map<String, dynamic> json) {
    aid = json['aid'];
    loginid = json['loginid'];
    desc = json['desc'];
    file = json['file'];
    date = json['date'];
    parentuserid = json['parentuserid'];
    studentname = json['studentname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['loginid'] = this.loginid;
    data['desc'] = this.desc;
    data['file'] = this.file;
    data['date'] = this.date;
    data['parentuserid'] = this.parentuserid;
    data['studentname'] = this.studentname;

    return data;
  }
}
