import 'dart:convert';

import 'package:carticket/config.dart';
import 'package:carticket/general/validate.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

MaterialColor bgcolor = Colors.green;
Color delcolor = Colors.red;
Color txtcolor = Colors.white;

NumberFormat numberFormat = NumberFormat.decimalPattern('en');

formatnumber(str) {
  var a = numberFormat.format(int.parse(str));
  return a;
}

Future updateactive(status) async {
  var url = Uri.parse(Config.path + 'message.php');
  var response = await http.post(url,
      body: jsonEncode({
        'action': 'active',
        'userid': Config.pid,
        'loginid': Config.loginid,
        'status': status
      }));

  if (response.body == 'success') {
  } else if (response.body == 'exist') {
  } else {}
}

Future savelog(description) async {
  var url = Uri.parse(Config.path + 'getdata.php');
  var response = await http.post(url,
      body: jsonEncode({
        'action': 'savelog',
        'description': description,
        'userid': Config.pid
      }));
}

Future savecardlone(
    BuildContext context, remainid, qty, price, amt, type, lqty, cqty) async {
  EasyLoading.show(status: 'loading....');
  var url = Uri.parse(Config.path + 'pos.php');
  var response = await http.post(url,
      body: jsonEncode({
        'action': 'savecartlone',
        'remainid': remainid,
        'qty': qty,
        'price': price,
        'amt': amt,
        'userid': Config.pid,
        'type': type,
        'lqty': lqty,
        'cqty': cqty
      }));

  print(response.body);
  if (response.body == 'success') {
    EasyLoading.dismiss();
    EasyLoading.showToast("Add To Cart", duration: Duration(milliseconds: 500));
  } else if (response.body == 'exist') {
    EasyLoading.dismiss();
    EasyLoading.showToast(
      "Item already exists in cart",
      duration: Duration(milliseconds: 500),
    );
  } else {}
}

Future alldeltecart(userid) async {
  var url = Uri.parse(Config.path + 'pos.php');
  var response = await http.post(url,
      body: jsonEncode({'action': 'alldeletecart', 'userid': userid}));
  if (response.body == 'success') {
  } else if (response.body == 'exist') {
  } else {}
}

Future showcartcount() async {
  var url = Uri.parse(Config.path + 'pos.php');
  var response =
      await http.post(url, body: jsonEncode({'action': 'showcartcount'}));

  return response.body;
}

Future savePaid(
    BuildContext context, subtotal, disc, tax, total, pay, change, vno) async {
  var url = Uri.parse(Config.path + 'pos.php');
  var response = await http.post(url,
      body: jsonEncode({
        'action': 'savepaid',
        'subtotal': subtotal,
        'disc': disc,
        'tax': tax,
        'total': total,
        'pay': pay,
        'change': change,
        'userid': Config.pid,
        'vno': vno
      }));
  if (response.body == 'success') {
    Fluttertoast.showToast(
        msg: 'success',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.CENTER_LEFT,
        backgroundColor: bgcolor,
        textColor: txtcolor);
  } else if (response.body == 'exist') {
    Fluttertoast.showToast(
        msg: 'already exists',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.CENTER_LEFT,
        backgroundColor: Colors.red,
        textColor: Colors.yellow);
  } else {}
}

MaterialButton btn(title, fun) {
  return MaterialButton(
      textColor: txtcolor,
      color: bgcolor,
      height: 45,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10))),
      onPressed: fun,
      child: Text(title));
}

//textformfield decoration
InputDecoration buildInputDecoration(String hintText, IconData icon) {
  return InputDecoration(
    prefixIcon: Icon(icon, color: Color.fromRGBO(50, 62, 72, 1.0)),
    hintText: hintText,
    contentPadding: EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
  );
}

//button box
MaterialButton longButtons(String title, Function fun,
    {Color color = Colors.blue, Color textColor = Colors.white}) {
  return MaterialButton(
    onPressed: () {
      fun;
    },
    textColor: textColor,
    color: color,
    child: SizedBox(
      width: double.infinity,
      child: Text(
        title,
        textAlign: TextAlign.center,
      ),
    ),
    height: 45,
    minWidth: 600,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10))),
  );
}

//textFormField
Widget textFormField() {
  String _username;
  return TextFormField(
    autofocus: false,
    onSaved: (value) => _username = value!,
    decoration: buildInputDecoration("Enter Email", Icons.email),
  );
}

//passwordFormField
Widget passFormField() {
  String _password = "";
  return TextFormField(
    autofocus: false,
    obscureText: true,
    validator: (value) => value == Null ? 'Please enter password' : null,
    onSaved: (value) => _password = value!,
    decoration: buildInputDecoration("Enter Password", Icons.lock),
  );
}

//FlatButton
Widget flatButton(Function fun, Icon icon, Text txt) {
  return Container(
      margin: EdgeInsets.all(25),
      child: ElevatedButton.icon(
        onPressed: () {
          fun;
        },
        icon: icon,
        label: txt,
      ));
}

Widget floatingAction() {
  return FloatingActionButton(
    child: Icon(Icons.navigation),
    backgroundColor: Colors.green,
    foregroundColor: Colors.white,
    onPressed: () => {},
  );
}

void showSnackBar(BuildContext context, String title) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
        content: Text(title),
        duration: Duration(milliseconds: 100),
        backgroundColor: bgcolor),
  );
}

Widget iconButton() {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      IconButton(
        icon: Icon(Icons.volume_up),
        iconSize: 50,
        color: Colors.brown,
        tooltip: 'Increase volume by 5',
        onPressed: () {},
      ),
      Text('Speaker Volume'),
    ],
  );
}

Widget row() {
  return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: <Widget>[
        Container(
          margin: EdgeInsets.all(12.0),
          padding: EdgeInsets.all(8.0),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8), color: Colors.green),
          child: Text(
            "React.js",
            style: TextStyle(color: Colors.yellowAccent, fontSize: 25),
          ),
        ),
        Container(
          margin: EdgeInsets.all(15.0),
          padding: EdgeInsets.all(8.0),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8), color: Colors.green),
          child: Text(
            "Flutter",
            style: TextStyle(color: Colors.yellowAccent, fontSize: 25),
          ),
        ),
        Container(
          margin: EdgeInsets.all(12.0),
          padding: EdgeInsets.all(8.0),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8), color: Colors.green),
          child: Text(
            "MySQL",
            style: TextStyle(color: Colors.yellowAccent, fontSize: 25),
          ),
        ),
        Container(
          margin: EdgeInsets.all(12.0),
          padding: EdgeInsets.all(8.0),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8), color: Colors.green),
          child: Text(
            "MySQL",
            style: TextStyle(color: Colors.yellowAccent, fontSize: 25),
          ),
        ),
      ]);
}

Widget form(BuildContext context) {
  final _formKey = GlobalKey<FormState>();

  return Form(
    key: _formKey,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        TextFormField(
          decoration: const InputDecoration(
            icon: const Icon(Icons.person),
            hintText: 'Enter your full name',
            labelText: 'Name',
          ),
          validator: (value) {
            if (value == Null) {
              return 'Please enter some text';
            }
            return null;
          },
        ),
        TextFormField(
          decoration: const InputDecoration(
            icon: const Icon(Icons.phone),
            hintText: 'Enter a phone number',
            labelText: 'Phone',
          ),
          validator: (value) {
            if (value == Null) {
              return 'Please enter valid phone number';
            }
            return null;
          },
        ),
        TextFormField(
          decoration: const InputDecoration(
            icon: const Icon(Icons.calendar_today),
            hintText: 'Enter your date of birth',
            labelText: 'Dob',
          ),
          validator: (value) {
            if (value == Null) {
              return 'Please enter valid date';
            }
            return null;
          },
        ),
      ],
    ),
  );
}

showAlertDialog(BuildContext context, String title, String msg) {
  // Create button
  Widget okButton = TextButton(
    child: Text("OK"),
    onPressed: () {
      // Navigator.of(context).pop();
      Navigator.pop(context, false);
    },
  );

  // Create AlertDialog
  AlertDialog alert = AlertDialog(
    title: Text(title),
    content: Text(msg),
    actions: [
      okButton,
    ],
  );

  // show the dialog
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}

textFieldDialog(BuildContext context) async {
  TextEditingController _textFieldController = TextEditingController();
  return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('TextField AlertDemo'),
          content: TextField(
            controller: _textFieldController,
            decoration: InputDecoration(hintText: "TextField in Dialog"),
          ),
          actions: <Widget>[
            new TextButton(
              child: new Text('SUBMIT'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            )
          ],
        );
      });
}

Widget card() {
  return Container(
    height: 200,
    padding: new EdgeInsets.all(10.0),
    child: Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      color: Colors.red,
      elevation: 10,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const ListTile(
            leading: Icon(Icons.album, size: 60),
            title: Text('Sonu Nigam', style: TextStyle(fontSize: 30.0)),
            subtitle: Text('Best of Sonu Nigam Music.',
                style: TextStyle(fontSize: 18.0)),
          ),
          ButtonBar(
            children: <Widget>[
              TextButton(
                child: const Text('Play'),
                onPressed: () {/* ... */},
              ),
              TextButton(
                child: const Text('Pause'),
                onPressed: () {/* ... */},
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

void showToast(String msg) {
  Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.red,
      textColor: Colors.yellow);
}

Widget checkBox() {
  bool value = false;
  return Row(children: <Widget>[
    SizedBox(
      width: 10,
    ),
    Text(
      'Checkbox without Header and Subtitle: ',
      style: TextStyle(fontSize: 17.0),
    ),
    Checkbox(
      checkColor: Colors.greenAccent,
      activeColor: Colors.red,
      value: value,
      onChanged: (value) {
        // setState(() {
        //   this.valuefirst = value;
        // });
      },
    ),
  ]);
}

Widget layout(String name, String description, String image, String price) {
  return Container(
      padding: EdgeInsets.all(2),
      height: 110,
      child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          color: Colors.green,
          elevation: 10,
          child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Image.asset(image),
                Expanded(
                    child: Container(
                        padding: EdgeInsets.all(5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            Text(name,
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            Text(description),
                            Text("Price: " + price.toString()),
                          ],
                        )))
              ])));
}

Widget dropDownButton() {
  List<String> _locations = ['A', 'B', 'C', 'D']; // Option 2
  String? _selectedLocation;
  return Container(
    child: Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      color: Colors.green,
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8.0),
        child: DropdownButton(
          hint: Text(''), // Not necessary for Option 1
          value: _selectedLocation!,
          onChanged: (newValue) {
            // setState(() {
            //   _selectedLocation = newValue;
            //   print(_selectedLocation);
            // });
          },
          items: _locations.map((location) {
            return DropdownMenuItem(
              child: new Text(location),
              value: location,
            );
          }).toList(),
        ),
      ),
    ),
  );
}

void gotoPage(BuildContext context, page) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => page,
    ),
  );
}

PopupMenuButton popBtn(BuildContext context, editfun, deletefun) {
  return PopupMenuButton(
    itemBuilder: (context) {
      return [
        PopupMenuItem<int>(
          value: 0,
          child: Text("Edit"),
        ),
        PopupMenuItem<int>(
          value: 1,
          child: Text("Delete"),
        ),
      ];
    },
    onSelected: (value) {
      if (value == 0) {
        editfun();
      } else if (value == 1) {
        deletefun();
      }
    },
  );
}

ElevatedButton elevatebtn(title, fun) {
  return ElevatedButton(
    onPressed: () {
      fun();
    },
    // style: ButtonStyle(elevation: MaterialStateProperty(12.0 )),
    style: ElevatedButton.styleFrom(
        elevation: 12.0, textStyle: const TextStyle(color: Colors.white)),
    child: Text(title),
  );
}

TextButton txtbtn(title, fun) {
  return TextButton(
    child: Text(
      title,
      style: TextStyle(
        color: Colors.green,
      ),
    ),
    onPressed: () {
      fun();
    },
  );
}

OutlinedButton outlinebtn(title, fun) {
  return OutlinedButton(
    child: Text(
      title,
      style: TextStyle(
        color: Colors.green,
      ),
    ),
    onPressed: () {
      fun();
    },
  );
}

IconButton iconbtn(icon, fun) {
  return IconButton(
    splashColor: Colors.yellow,
    icon: Icon(icon),
    color: Colors.green,
    onPressed: () {
      fun();
    },
  );
}

OutlinedButton icontxtbtn(icon, title, fun) {
  return OutlinedButton(
    onPressed: () {},
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.black,
          ),
        ), // <-- Text

        Icon(
          // <-- Icon
          icon,
          size: 20.0,
        ),
      ],
    ),
  );
}

TextFormField txtForm() {
  return TextFormField(
    decoration: InputDecoration(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 3, color: Colors.greenAccent),
        borderRadius: BorderRadius.circular(50.0), //<-- SEE HERE
      ),
    ),
  );
}

Widget showListView(users) {
  return ListView.builder(
    itemCount: users.length,
    itemBuilder: (context, index) {
      return ListTile(
          title: Text(users[index].username),
          leading: Icon(Icons.verified_user),
          subtitle: Text(users[index].password),
          trailing: popBtn(context, '', ''));
    },
  );
}

Widget showGridView(list) {
  return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, crossAxisSpacing: 4.0, mainAxisSpacing: 4.0),
      itemCount: list.length,
      itemBuilder: (BuildContext ctx, index) {
        return Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Colors.amber, borderRadius: BorderRadius.circular(15)),
          child: Text(list[index].username),
        );
      });
}

void gotoPagewithShow(context, page, fun, msg) {
  Navigator.push(context, MaterialPageRoute(builder: (context) => page))
      .then((data) {
    if (data != null) {
      fun();
      showSnackBar(context, msg);
    }
  });
}

void showModel(context) async {
  return await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setState) {
          return AlertDialog(
            title: Center(
              child: Text("Title"),
            ),
            content: Form(
              key: null,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: null,
                    obscureText: false,
                    decoration: InputDecoration(
                      hintText: 'Enter Category Name',
                      suffixIcon: IconButton(
                        icon: Icon(Icons.cancel),
                        onPressed: () {},
                      ),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context, false);
                },
                child: Text(
                  "cancel",
                  style: TextStyle(color: Colors.red),
                ),
              ),
              txtbtn('save', '')
            ],
          );
        });
      });
}

void showConfirmDialog(context, title, msg, okfun) async {
  return await showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(msg),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(ctx).pop();
          },
          child: Text("NO"),
        ),
        txtbtn('OK', okfun),
      ],
    ),
  );
}

void closeModel(context) {
  Navigator.pop(context, false);
}

Widget showTable(users) {
  var i = 1;
  return Table(
    border: TableBorder.all(style: BorderStyle.solid, width: 1),
    children: [
      TableRow(children: [
        Column(children: [
          Text('စဉ်',
              style: TextStyle(
                fontSize: 12.0,
              ),
              textAlign: TextAlign.center)
        ]),
        Column(children: [
          Text('အမည်',
              style: TextStyle(fontSize: 12.0), textAlign: TextAlign.center)
        ]),
        Column(
            children: [Text('ဖုန်းနံပါတ်', style: TextStyle(fontSize: 12.0))]),
        Column(children: [
          Text('လိပ်စာ', style: TextStyle(fontSize: 12.0)),
        ]),
      ]),
      ...users.map((e) => TableRow(children: [
            Column(children: [Text((i++).toString())]),
            Column(children: [Text(e.username)]),
            Column(children: [Text(e.password)]),
            Column(children: [Text(e.password)]),
          ])),
    ],
  );
}

Widget showDataTable(users) {
  var i = 1;
  return DataTable(
    showBottomBorder: true,
    headingRowColor:
        MaterialStateProperty.resolveWith((states) => Colors.black),
    // border: TableBorder.all(
    //     color: Colors.black, style: BorderStyle.solid, width: 1),
    columns: [
      DataColumn(
          label: Text('စဉ်',
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.white))),
      DataColumn(
          label: Text('အကြိမ်ရေ',
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.white))),
      DataColumn(
          label: Text('အဆ',
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.white))),
      DataColumn(
          label: Text('ပြင်/ဖျက်',
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.white))),
    ],
    rows: [
      ...users.map((e) {
        return DataRow(
          cells: [
            DataCell(Text((i++).toString())),
            DataCell(Text(e.name)),
            DataCell(Text(e.amount)),
          ],
        );
      })
    ],
  );
}
