import 'dart:convert';

FeeDetailModel feedetailDataFromJson(String str) =>
    FeeDetailModel.fromJson(json.decode(str));

String feedetailDataToJson(FeeDetailModel data) => json.encode(data.toJson());

class FeeDetailModel {
  int? total;
  List<FeeDetailData>? data;

  FeeDetailModel({this.total, this.data});

  FeeDetailModel.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    if (json['data'] != null) {
      data = <FeeDetailData>[];
      json['data'].forEach((v) {
        data!.add(new FeeDetailData.fromJson(v));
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

class FeeDetailData {
  String? aid;
  String? vno;
  String? cash;
  String? mobile;
  String? mobilermk;
  String? totalamt;
  String? payuser;
  String? paydate;
  String? date;
  String? loginid;
  String? feevno;
  String? payname;
  String? receivename;
  String? payformonth;

  FeeDetailData(
      {this.aid,
      this.vno,
      this.cash,
      this.mobile,
      this.mobilermk,
      this.totalamt,
      this.payuser,
      this.paydate,
      this.date,
      this.loginid,
      this.feevno,
      this.payname,
      this.receivename,
      this.payformonth});

  FeeDetailData.fromJson(Map<String, dynamic> json) {
    aid = json['aid'];
    vno = json['vno'];
    cash = json['cash'];
    mobile = json['mobile'];
    mobilermk = json['mobilermk'];
    totalamt = json['totalamt'];
    payuser = json['payuser'];
    paydate = json['paydate'];
    date = json['date'];
    loginid = json['loginid'];
    feevno = json['feevno'];
    payname = json['payname'];
    receivename = json['receivename'];
    payformonth = json['payformonth'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['aid'] = this.aid;
    data['vno'] = this.vno;
    data['cash'] = this.cash;
    data['mobile'] = this.mobile;
    data['mobilermk'] = this.mobilermk;
    data['totalamt'] = this.totalamt;
    data['payuser'] = this.payuser;
    data['paydate'] = this.paydate;
    data['date'] = this.date;
    data['loginid'] = this.loginid;
    data['feevno'] = this.feevno;
    data['payname'] = this.payname;
    data['receivename'] = this.receivename;
    data['payformonth'] = this.payformonth;
    return data;
  }
}
