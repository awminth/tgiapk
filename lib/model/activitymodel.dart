import 'dart:convert';

ActivityModel activityDataFromJson(String str) =>
    ActivityModel.fromJson(json.decode(str));

String activityDataToJson(ActivityModel data) => json.encode(data.toJson());

class ActivityModel {
  int? total = 0;
  List<ActivityData>? data;

  ActivityModel({this.total, this.data});

  ActivityModel.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    if (json['data'] != null) {
      data = <ActivityData>[];
      json['data'].forEach((v) {
        data!.add(new ActivityData.fromJson(v));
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

class ActivityData {
  String? aid;
  String? loginid;
  String? earstudentid;
  String? desc;
  String? date;
  String? studentname;
  String? earyearname;
  String? gname;
  String? filename;

  ActivityData(
      {this.aid,
      this.loginid,
      this.earstudentid,
      this.desc,
      this.date,
      this.studentname,
      this.earyearname,
      this.gname,
      this.filename});

  ActivityData.fromJson(Map<String, dynamic> json) {
    aid = json['aid'];
    loginid = json['loginid'];
    earstudentid = json['earstudentid'];
    desc = json['desc'];
    date = json['date'];
    studentname = json['studentname'];
    earyearname = json['earyearname'];
    gname = json['gname'];
    filename = json['filename'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['loginid'] = this.loginid;
    data['earstudentid'] = this.earstudentid;
    data['desc'] = this.desc;
    data['date'] = this.date;
    data['studentname'] = this.studentname;
    data['earyearname'] = this.earyearname;
    data['gname'] = this.gname;
    data['filename'] = this.filename;
    return data;
  }
}
