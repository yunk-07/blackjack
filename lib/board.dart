import 'dart:io';
import 'dart:math';

import 'package:blackjack/main.dart';
import 'package:blackjack/window.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Board extends StatefulWidget {
  const Board({super.key});

  @override
  State<Board> createState() => _BoardState();
}

Map<int, String> poker_path = {
  1: 'images/poker/1.png',
  2: 'images/poker/2.png',
  3: 'images/poker/3.png',
  4: 'images/poker/4.png',
  5: 'images/poker/5.png',
  6: 'images/poker/6.png',
  7: 'images/poker/7.png',
  8: 'images/poker/8.png',
  9: 'images/poker/9.png',
  10: 'images/poker/10.png',
  11: 'images/poker/11.png',
  12: 'images/poker/12.png',
  13: 'images/poker/13.png',
};

class _BoardState extends State<Board> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  final goNum = TextEditingController();

  List<Widget> manPoker = [
    Container(
      width: 150,
      height: 200,
      margin: EdgeInsets.only(left: 20),
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: Colors.grey,
                offset: Offset(0,0),
                blurRadius: 2
            )
          ],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white, width: 1),
          image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage('images/back/back3.png'))),
    ),
  ];
  List<Widget> minePoker = [
    Container(
      width: 150,
      height: 200,
      margin: EdgeInsets.only(left: 20),
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: Colors.grey,
                offset: Offset(0,0),
                blurRadius: 2
            )
          ],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white, width: 1),
          image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage('images/back/back2.png'))),
    ),
  ];

  List<int> poker_list = [];

  int random_poker() {
    for (int i = 0; i < 4; i++) {
      for (int j = 1; j <= 13; j++) {
        poker_list.add(j);
      }
    }
    poker_list.shuffle();
    int rand = Random().nextInt(poker_list.length);
    return poker_list[rand];
  }

  int manDian = 0;
  int mineDian = 0;

  var manLeft = -30;
  var mineLeft = -30;

  void add_poker(random_poker()) {
    mineLeft += 50;

    int num = random_poker();



    Widget new_poker = AnimatedBuilder(
      animation: _animation,
      builder: (BuildContext context, Widget? child) { 
        return SlideTransition(position: _animation,child: child,);
      },
      child: Container(
        width: 150,
        height: 200,
        margin: EdgeInsets.only(left: mineLeft.toDouble()),
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                  color: Colors.grey,
                  offset: Offset(0,0),
                  blurRadius: 2
              )
            ],
            borderRadius: BorderRadius.circular(15),
            // border: Border.all(color: Colors.white, width: 1),
            image: DecorationImage(image: AssetImage('${poker_path[num]}'))),
      ),
    );

    minePoker.add(new_poker);
    minePoker.add(
      Container(
        width: 150,
        height: 200,
        margin: EdgeInsets.only(left: mineLeft.toDouble() + 50),
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                  color: Colors.grey,
                  offset: Offset(0,0),
                  blurRadius: 2
              )
            ],
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white, width: 1),
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage('images/back/back2.png'))),
      ),
    );

    if (num <= 10) {
      if (num == 1 && mineDian == 0 || num == 1 && mineDian == 10) {
        mineDian += 11;
      } else {
        mineDian += num;
      }
    } else {
      mineDian += 10;
    }
    print('我增加了：$mineDian');

    game_over();

    setState(() {});
  }

  void add_man_poker(random_poker()) {
    manLeft += 50;

    int num = random_poker();

    Widget new_poker = AnimatedBuilder(
      animation: _animation,
      builder: (BuildContext context, Widget? child) {
        return SlideTransition(position: _animation,child: child,);
      },
      child: Container(
        width: 150,
        height: 200,
        margin: EdgeInsets.only(left: manLeft.toDouble()),
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.grey,
                offset: Offset(0,0),
                blurRadius: 2
              )
            ],
            borderRadius: BorderRadius.circular(15),
            // border: Border.all(color: Colors.white, width: 1),
            image: DecorationImage(image: AssetImage('${poker_path[num]}'))),
      ),
    );

    manPoker.add(new_poker);

    if (num <= 10) {
      if (num == 1 && manDian == 0 || num == 1 && manDian == 10) {
        manDian += 11;
      } else {
        manDian += num;
      }
    } else {
      manDian += 10;
    }
    print('Man增加了：$manDian');

    game_man_over();

    setState(() {});
  }

  void game_over() {
    if (mineDian > 21) {
      over_ding = 0 - ding * doubNum * 2;
      int newMoney = int.parse(myMoney) + over_ding;
      myMoney = newMoney.toString();
      save(int.parse(myMoney));
      over_window(doubNum, over_ding, ding, '你爆了', context);
    }
  }

  void game_man_over() {
    if (manDian > 21) {
      over_ding = ding * doubNum * 2;
      int newMoney = int.parse(myMoney) + over_ding;
      myMoney = newMoney.toString();
      save(int.parse(myMoney));
      over_window(doubNum, over_ding, ding, '他自爆了', context);
    }
  }

  var myMoney = null;

  bool ifzhu = false;

  void read() async {
    myMoney = await readMoney();
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    read();

    _controller =
        AnimationController(duration: Duration(seconds: 1), vsync: this);

    _animation = Tween<Offset>(
      begin: Offset(-1, 0),
      end: Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));



    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward();
    });
  }


  int ding = 0;
  int first_ding = 0;
  int over_ding = 0;
  var doub = '';
  int doubNum = 1;

  void GoNum(int zhu) {
    int Num;
    if (goNum.text.isEmpty) {
      Num = 0;
    } else {
      Num = int.parse(goNum.text);
    }
    Num += zhu;
    goNum.text = Num.toString();

    if (int.parse(goNum.text) > int.parse(myMoney)) {
      goNum.text = myMoney;
      showWindow('这里不让贷款', context);
    }
    setState(() {});
  }

  void firstGo() {
    add_poker(random_poker);
    add_man_poker(random_poker);
  }

  void manAddAi() async {
    await Future.delayed(Duration(seconds: 1), () {
      for (int i = 0; i < 4; i++) {
        if (manDian <= 15) {
          add_man_poker(random_poker);
        }
      }
    });

    Future.delayed(Duration(seconds: 1),(){
      mathWin();
    });
  }

  void mathWin() {
    if (manDian == mineDian) {
      over_ding = 0 - first_ding;
      int newMoney = int.parse(myMoney) + over_ding;
      myMoney = newMoney.toString();
      save(int.parse(myMoney));
      over_window(doubNum, over_ding, ding, '平局', context);
    } else {
      if (mineDian > manDian) {
        over_ding = ding * doubNum * 2;
        int newMoney = int.parse(myMoney) + over_ding;
        myMoney = newMoney.toString();
        save(int.parse(myMoney));
        over_window(doubNum, over_ding, ding, '你赢了', context);
      } else {
        if (manDian <= 21) {
          over_ding = 0 - ding * doubNum * 2;
          int newMoney = int.parse(myMoney) + over_ding;
          myMoney = newMoney.toString();
          save(int.parse(myMoney));
          over_window(doubNum, over_ding, ding, '你输了', context);
        }
      }
    }
  }

  bool napai = false;
  Color doub_color = Colors.orange;

  bool v = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[400],
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Colors.green,
              image: DecorationImage(
                  image: AssetImage('images/back/background.png'),
                  fit: BoxFit.fill),
            ),
          ),
          ListView(
            physics: NeverScrollableScrollPhysics(),
            children: [
              WillPopScope(
                  child: Container(),
                  onWillPop: () async {
                    return await showDialog(
                        context: context,
                        builder: (ctx) {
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
                                  child: Column(
                                    children: [
                                      SizedBox(height: 6,),
                                      Center(
                                        child: Text(
                                          '赌了就没回头路',
                                          style: TextStyle(
                                              fontSize: 20,
                                              color: Colors.white,
                                              decoration: TextDecoration.none),
                                        ),
                                      ),
                                      SizedBox(height:15,),
                                      GestureDetector(
                                        onTap: () {
                                          int newMoney =
                                              int.parse(myMoney) - 500;
                                          Tor(MyHomePage(), context);
                                          save(newMoney);
                                        },
                                        child: Container(
                                          height: 38,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(5),
                                            color: Colors.blue,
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
                                            '交500离开',
                                            style: TextStyle(
                                                fontSize: 20,
                                                color: Colors.white
                                            ,decoration: TextDecoration.none),
                                          )),
                                        ),
                                      )
                                    ],
                                  )),
                            ],
                          );
                        });
                  }),
              Column(
                children: [
                  Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 200,
                        decoration: BoxDecoration(
                            color: Color.fromARGB(180, 85, 225, 85),
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10))),
                        child: Stack(children: manPoker),
                      ),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color.fromARGB(180, 85, 225, 85),
                        ),
                        height: 50,
                        child: Center(
                          child: Text(
                            '${manDian}',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: Colors.red),
                          ),
                        ),
                      )
                    ],
                  ),
                  Column(
                    children: [
                      GestureDetector(
                        onVerticalDragStart: (d){
                          v = true;
                          setState(() {
                          });
                        },
                        onVerticalDragUpdate: (d){
                          if(v){
                            if(ifzhu){
                              if(d.delta.dy<0){
                                v = false;
                                napai = true;
                                doub_color = Colors.grey;
                                add_poker(random_poker);
                              }
                            }
                          }
                        },
                        onVerticalDragEnd: (d){
                          v = true;
                          setState(() {
                          });
                        },
                        child: Container(
                          width: double.infinity,
                          height: 200,
                          decoration: BoxDecoration(
                            color: Color.fromARGB(200, 139, 88, 85),
                          ),
                          child: Stack(children: minePoker),
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: Color.fromARGB(200, 139, 88, 85),
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(10),
                                bottomRight: Radius.circular(10))),
                        height: 50,
                        child: Center(
                          child: Text(
                            '${mineDian}',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                  ifzhu
                      ? SizedBox()
                      : Center(
                          child: Text(
                            '自定义',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                  ifzhu
                      ? SizedBox()
                      : Container(
                          width: 380,
                          height: 60,
                          padding: EdgeInsets.only(left: 20),
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.yellowAccent,width: 6),
                              borderRadius: BorderRadius.circular(10)),
                          child: TextField(
                            style: TextStyle(
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                fontSize: 24),
                            controller: goNum,
                            decoration:
                                InputDecoration(border: InputBorder.none),
                            keyboardType: TextInputType.datetime,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(10),
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9]'))
                            ],
                          )),
                  ifzhu
                      ? Center(
                          child: Text(
                            '已下注${ding}',
                            style: TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        )
                      : SizedBox(height: 15,),
                  Center(
                    child: Text(
                      '现金：${myMoney}',
                      style: TextStyle(
                        color: Colors.yellow,
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  SlideTransition(
                    position: _animation,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ifzhu
                            ? SizedBox()
                            : GestureDetector(
                                onTap: () {
                                  if (goNum.text.isEmpty) {
                                    showWindow('没钱就出去', context);
                                    Future.delayed(Duration(seconds: 2), () {
                                      exit(0);
                                    });
                                  } else {
                                    if (int.parse(goNum.text) > 0 && int.parse(goNum.text) <= int.parse(myMoney)) {
                                      ifzhu = true;
                                      first_ding = int.parse(goNum.text);
                                      ding = int.parse(goNum.text);
                                      // print(ding);
                                      firstGo();
                                    } else {
                                      goNum.text = myMoney;
                                      showWindow('这里不让贷款', context);
                                    }
                                  }
                                },
                                child: Container(
                                  width: 100,
                                  height: 80,
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.yellowAccent,width: 4),
                                      borderRadius: BorderRadius.circular(10),
                                      color: Color.fromARGB(200,185, 15, 25),
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.grey,
                                            offset: Offset(0, 0),
                                            blurRadius: 3)
                                      ]),
                                  child: Center(
                                    child: Text(
                                      '看牌',
                                      style: TextStyle(
                                        color: Colors.white,
                                          fontWeight: FontWeight.w900,
                                          fontSize: 25),
                                    ),
                                  ),
                                ),
                              ),
                        SizedBox(
                          width: 10,
                        ),
                        ifzhu
                            ? Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      if (napai == false) {
                                        if (ding * doubNum * 2 <
                                            int.parse(myMoney)) {
                                          doub = 'X';
                                          doubNum *= 2;
                                        } else {
                                          showWindow('你可没那么多钱', context);
                                        }
                                      }
                                      setState(() {});
                                    },
                                    child: Container(
                                        width: 160,
                                        height: 100,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: doub_color,
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.grey,
                                                  offset: Offset(0, 0),
                                                  blurRadius: 3)
                                            ]),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              '加倍${doub}${doubNum}',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 20,
                                                  color: Colors.white),
                                            ),
                                          ],
                                        )),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      napai = true;
                                      doub_color = Colors.grey;
                                      add_poker(random_poker);
                                      setState(() {
                                      });
                                    },
                                    child: Container(
                                        width: 100,
                                        height: 100,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Colors.green,
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.grey,
                                                  offset: Offset(0, 0),
                                                  blurRadius: 3)
                                            ]),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              '拿牌',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 20,
                                                  color: Colors.white),
                                            ),
                                          ],
                                        )),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      manAddAi();
                                    },
                                    child: Container(
                                        width: 100,
                                        height: 100,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Colors.blue,
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.grey,
                                                  offset: Offset(0, 0),
                                                  blurRadius: 3)
                                            ]),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              '出牌',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 20,
                                                  color: Colors.white),
                                            ),
                                          ],
                                        )),
                                  ),
                                ],
                              )
                            : Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      GoNum(10);
                                    },
                                    child: Container(
                                        width: 80,
                                        height: 80,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Colors.blue,
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.grey,
                                                  offset: Offset(0, 0),
                                                  blurRadius: 3)
                                            ]),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.attach_money,
                                              color: Colors.white,
                                            ),
                                            Text(
                                              '10',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 20,
                                                  color: Colors.white),
                                            ),
                                          ],
                                        )),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      GoNum(100);
                                    },
                                    child: Container(
                                        width: 80,
                                        height: 80,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Colors.green,
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.grey,
                                                  offset: Offset(0, 0),
                                                  blurRadius: 3)
                                            ]),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.attach_money,
                                              color: Colors.white,
                                            ),
                                            Text(
                                              '100',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 20,
                                                  color: Colors.white),
                                            ),
                                          ],
                                        )),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      GoNum(1000);
                                    },
                                    child: Container(
                                        width: 80,
                                        height: 80,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Colors.orange,
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.grey,
                                                  offset: Offset(0, 0),
                                                  blurRadius: 3)
                                            ]),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.attach_money,
                                              color: Colors.white,
                                            ),
                                            Text(
                                              '1000',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 20,
                                                  color: Colors.white),
                                            ),
                                          ],
                                        )),
                                  ),
                                ],
                              )
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}


