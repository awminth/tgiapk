import 'dart:convert';

FeeModel feeDataFromJson(String str) => FeeModel.fromJson(json.decode(str));

String feeDataToJson(FeeModel data) => json.encode(data.toJson());

class FeeModel {
  int? total;
  List<FeeData>? data;

  FeeModel({this.total, this.data});

  FeeModel.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    if (json['data'] != null) {
      data = <FeeData>[];
      json['data'].forEach((v) {
        data!.add(new FeeData.fromJson(v));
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

class FeeData {
  String? aid;
  String? monthname;
  String? studentname;
  String? studentid;
  String? earstudentid;
  String? earyearid;
  String? feeamount;
  String? total;
  String? cash;
  String? mobile;
  String? mobilermk;
  String? totalpay;
  String? paydate;
  String? remain;
  String? gradeid;
  String? gname;
  String? vno;
  String? disc;
  String? remark;

  FeeData(
      {this.aid,
      this.earstudentid,
      this.monthname,
      this.studentname,
      this.studentid,
      this.earyearid,
      this.feeamount,
      this.total,
      this.cash,
      this.mobile,
      this.mobilermk,
      this.totalpay,
      this.paydate,
      this.gradeid,
      this.remain,
      this.vno,
      this.disc,
      this.gname,
      this.remark});

  FeeData.fromJson(Map<String, dynamic> json) {
    aid = json['aid'];
    earstudentid = json['earstudentid'];
    monthname = json['monthname'];
    studentname = json['studentname'];
    studentid = json['studentid'];
    earyearid = json['earyearid'];
    feeamount = json['amt'];
    total = json['total'];
    cash = json['cash'];
    mobile = json['mobile'];
    mobilermk = json['mobilermk'];
    totalpay = json['totalpay'];
    paydate = json['date'];
    gradeid = json['gradeid'];
    remain = json['remain'];
    vno = json['vno'];
    disc = json['disc'];
    gname = json['gname'];
    remark = json['remark'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['earstudentid'] = this.earstudentid;
    data['monthname'] = this.monthname;
    data['studentname'] = this.studentname;
    data['studentid'] = this.studentid;
    data['earyearid'] = this.earyearid;
    data['feeamount'] = this.feeamount;
    data['total'] = this.total;
    data['cash'] = this.cash;
    data['mobile'] = this.mobile;
    data['mobilermk'] = this.mobilermk;
    data['totalpay'] = this.totalpay;
    data['paydate'] = this.paydate;
    data['gradeid'] = this.gradeid;
    data['remain'] = this.remain;
    data['vno'] = this.vno;
    data['disc'] = this.disc;
    data['gname'] = this.gname;
    data['remark'] = this.remark;
    return data;
  }
}
