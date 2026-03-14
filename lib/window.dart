import 'dart:convert';
import 'dart:io';

import 'package:blackjack/board.dart';

import 'main.dart';
import 'package:flutter/material.dart';

Tor(path, context) {
  Navigator.push(context, MaterialPageRoute(builder: (context) => path));
}

final f = File('data/data/com.example.blackjack/data');
final f2 = File('data/data/com.example.blackjack/bank');

void save(money) {
  f.writeAsStringSync(jsonEncode({'money': '$money'}));
}

void bank_save(bank){
  f2.writeAsStringSync(jsonEncode({'bank': '$bank'}));
}

String readMoney() {
  if (!f.existsSync()) {
    save(1000);
  }

  final mydata = f.readAsStringSync();
  final getdata = jsonDecode(mydata);
  final data = Map<String, dynamic>.from(getdata);
  final money = data['money'];
  return money;
}

String readBank() {
  if (!f2.existsSync()) {
    bank_save(0);
  }

  final mydata = f2.readAsStringSync();
  final getdata = jsonDecode(mydata);
  final data = Map<String, dynamic>.from(getdata);
  final bank = data['bank'];
  return bank;
}

over_window(doubNum,over_ding,ding,text, context) {
  showDialog(
      barrierDismissible: false,
      context: context,
      builder: (ctx) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            WillPopScope(
                child: Container(),
                onWillPop: () {
                  return Tor(MyHomePage(), context);
                }),
            Container(
                width: 380,
                height: 240,
                decoration: BoxDecoration(
                    color: Color.fromARGB(200,185, 15, 25),
                    border: Border.all(color: Colors.yellowAccent,width: 6),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey,
                          offset: Offset(0, 0),
                          blurRadius: 3)
                    ]),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        '${text}',
                        style: TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                            decoration: TextDecoration.none),
                      ),
                    ),
                Text(
                        "下注：'${ding}'",
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            decoration: TextDecoration.none),
                      ),

              Text(
                        "倍数：'X${doubNum}'",
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            decoration: TextDecoration.none),
                      ),

                    Text(
                        "收益：'${over_ding}'",
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            decoration: TextDecoration.none),
                      ),

                    SizedBox(height: 48,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: (){
                            Tor(MyHomePage(), context);
                          },
                          child: Container(
                            width:184,
                            height: 50,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.blue,width: 4),
                                borderRadius: BorderRadius.circular(5),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.grey,
                                      offset: Offset(0,0),
                                      blurRadius: 2
                                  )
                                ]
                            ),
                            child: Center(
                              child: Text(
                                '返回主页',
                                style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.black,
                                    decoration: TextDecoration.none),
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: (){
                            Tor(Board(), context);
                          },
                          child: Container(
                            width:184,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(5),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey,
                                  offset: Offset(0,0),
                                  blurRadius: 2
                                )
                              ]
                            ),
                            child: Center(
                              child: Text(
                                '再来一把',
                                style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.white,
                                    decoration: TextDecoration.none),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                )),
          ],
        );
      });
}


showWindow(text,context){
  showDialog(context: context, builder: (ctx){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
            width: 200,
            height: 100,
            decoration: BoxDecoration(
                color: Color.fromARGB(200,185, 15, 25),
                border: Border.all(color: Colors.yellowAccent,width: 6),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                      color: Colors.grey,
                      offset: Offset(0, 0),
                      blurRadius: 3)
                ]),
            child:
                Center(
                  child: Text(
                    '${text}',
                    style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        decoration: TextDecoration.none),
                  ),
                ),
              ),
      ],
    );
  });
}
