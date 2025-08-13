import 'dart:convert';

ExamDetailModel examdetailDataFromJson(String str) =>
    ExamDetailModel.fromJson(json.decode(str));

String examdetailDataToJson(ExamDetailModel data) => json.encode(data.toJson());

class ExamDetailModel {
  int? total;
  List<ExamDetailData>? data;

  ExamDetailModel({this.total, this.data});

  ExamDetailModel.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    if (json['data'] != null) {
      data = <ExamDetailData>[];
      json['data'].forEach((v) {
        data!.add(new ExamDetailData.fromJson(v));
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

class ExamDetailData {
  String? aid;
  String? loginid;
  String? earstudentid;
  String? examtypeid;
  String? subjectid;
  String? paymark;
  String? getmark;
  String? result;
  String? d;
  String? date;
  String? studentname;
  String? subjectname;
  String? examname;

  ExamDetailData(
      {this.aid,
      this.loginid,
      this.earstudentid,
      this.examtypeid,
      this.subjectid,
      this.paymark,
      this.getmark,
      this.result,
      this.d,
      this.date,
      this.studentname,
      this.subjectname,
      this.examname});

  ExamDetailData.fromJson(Map<String, dynamic> json) {
    aid = json['aid'];
    loginid = json['loginid'];
    earstudentid = json['earstudentid'];
    examtypeid = json['examtypeid'];
    subjectid = json['subjectid'];
    paymark = json['paymark'];
    getmark = json['getmark'];
    result = json['result'];
    d = json['d'];
    date = json['date'];
    studentname = json['studentname'];
    subjectname = json['subjectname'];
    examname = json['examname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['loginid'] = this.loginid;
    data['earstudentid'] = this.earstudentid;
    data['examtypeid'] = this.examtypeid;
    data['subjectid'] = this.subjectid;
    data['paymark'] = this.paymark;
    data['getmark'] = this.getmark;
    data['result'] = this.result;
    data['d'] = this.d;
    data['date'] = this.date;
    data['studentname'] = this.studentname;
    data['subjectname'] = this.subjectname;
    data['examname'] = this.examname;
    return data;
  }
}
