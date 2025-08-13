import 'dart:convert';

TimeTableModel timetableDataFromJson(String str) =>
    TimeTableModel.fromJson(json.decode(str));

String timetableDataToJson(TimeTableModel data) => json.encode(data.toJson());

class TimeTableModel {
  List<TimeTableData>? data;

  TimeTableModel({this.data});

  TimeTableModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <TimeTableData>[];
      json['data'].forEach((v) {
        data!.add(new TimeTableData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TimeTableData {
  String? aid;
  String? loginid;
  String? earyearid;
  String? gradeid;
  String? timeid;
  String? teacherid;
  String? subjectid;
  String? date;
  String? dname;
  String? earyearname;
  String? gradename;
  String? timename;
  String? teachername;
  String? subjectname;

  TimeTableData(
      {this.aid,
      this.loginid,
      this.earyearid,
      this.gradeid,
      this.timeid,
      this.teacherid,
      this.subjectid,
      this.date,
      this.dname,
      this.earyearname,
      this.gradename,
      this.timename,
      this.teachername,
      this.subjectname});

  TimeTableData.fromJson(Map<String?, dynamic> json) {
    aid = json['aid'];
    loginid = json['loginid'];
    earyearid = json['earyearid'];
    gradeid = json['gradeid'];
    timeid = json['timeid'];
    teacherid = json['teacherid'];
    subjectid = json['subjectid'];
    date = json['date'];
    dname = json['dname'];
    earyearname = json['earyearname'];
    gradename = json['gradename'];
    timename = json['timename'];
    teachername = json['teachername'];
    subjectname = json['subjectname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['loginid'] = this.loginid;
    data['earyearid'] = this.earyearid;
    data['gradeid'] = this.gradeid;
    data['timeid'] = this.timeid;
    data['teacherid'] = this.teacherid;
    data['subjectid'] = this.subjectid;
    data['date'] = this.date;
    data['dname'] = this.dname;
    data['earyearname'] = this.earyearname;
    data['gradename'] = this.gradename;
    data['timename'] = this.timename;
    data['teachername'] = this.teachername;
    data['subjectname'] = this.subjectname;
    return data;
  }
}
