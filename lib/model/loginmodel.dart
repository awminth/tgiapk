class LoginModel {
  bool? status;
  String? aid;
  String? name;
  String? phno;
  String? email;
  String? username;
  String? password;
  String? loginid;
  String? studentid;
  String? message;

  LoginModel(
      {this.status,
      this.aid,
      this.name,
      this.phno,
      this.email,
      this.username,
      this.password,
      this.loginid,
      this.studentid,
      this.message});

  LoginModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    aid = json['aid'];
    name = json['name'];
    phno = json['phno'];
    email = json['email'];
    username = json['username'];
    password = json['password'];
    loginid = json['loginid'];
    studentid = json['studentid'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['aid'] = this.aid;
    data['name'] = this.name;
    data['phno'] = this.phno;
    data['email'] = this.email;
    data['username'] = this.username;
    data['password'] = this.password;
    data['loginid'] = this.loginid;
    data['studentid'] = this.studentid;
    data['message'] = this.message;
    return data;
  }
}
