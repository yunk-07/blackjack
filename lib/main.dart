import 'package:blackjack/bank.dart';
import 'package:blackjack/board.dart';
import 'package:blackjack/window.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with SingleTickerProviderStateMixin{

  late AnimationController _controller;
  late Animation<Offset> _animation;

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

    _controller.forward();

    setState(() {
    });
  }

  var mymoney = null;
  var mybank = null;
  var mymoneyText = null;
  var mybankText = null;

  void read()async{
    mymoney = await readMoney();

    mybank = await readBank();

    int moreMoney = int.parse(mymoney);
    if(moreMoney>0){
      if(moreMoney/100000000 >=1){
        var text = moreMoney/100000000;
        mymoneyText = '${text}b';
      }else{
        if(moreMoney/10000 >= 1){
          var text = moreMoney/10000;
          mymoneyText = '${text}w';
        }else{
          mymoneyText = moreMoney;
        }
      }
    }else{
      if(moreMoney/100000000 <=-1){
        var text = moreMoney/100000000;
        mymoneyText = '${text}b';
      }else{
        if(moreMoney/10000 <= -1){
          var text = moreMoney/10000;
          mymoneyText = '${text}w';
        }else{
          mymoneyText = moreMoney;
        }
      }
    }


    //
    int moreBank = int.parse(mybank);
    if(moreBank > 0){
      if(moreBank/100000000 >=1){
        var text = moreBank/100000000;
        mybankText = '${text}b';
      }else{
        if(moreBank/10000 >= 1){
          var text = moreBank/10000;
          mybankText = '${text}w';
        }else{
          mybankText = mybank;
        }
      }
    }else{
      if(moreBank/100000000 <=-1){
        var text = moreBank/100000000;
        mybankText = '${text}b';
      }else{
        if(moreBank/10000 <= -1){
          var text = moreBank/10000;
          mybankText = '${text}w';
        }else{
          mybankText = mybank;
        }
      }
    }

    setState(() {
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color.fromARGB(200, 139, 88, 85),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Colors.green,
              image: DecorationImage(image: AssetImage('images/back/background.png'),fit: BoxFit.fill),
            ),
          ),
          ListView(
            physics: NeverScrollableScrollPhysics(),
            children: [
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(width: 20,),
                      Row(
                        children: [
                          Icon(Icons.attach_money,color: Colors.yellow,),
                          Text('${mymoneyText}',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w900,color: Colors.yellow),)
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(width: 20,),
                      Row(
                        children: [
                          Icon(Icons.shopify_outlined,color: Colors.yellow,),
                          Text('${mybankText}',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w900,color: Colors.yellow),)
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 70,),
                  SlideTransition(
                      position: _animation,
                      child: Text('二十一点',style: TextStyle(fontWeight: FontWeight.w900,fontSize: 60,color: Colors.white),)),
                  SizedBox(height: 200,),

                  GestureDetector(
                    onTap: (){
                      Tor(Board(), context);
                    },
                    child: SlideTransition(
                      position: _animation,
                      child: Container(
                        width: 280,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.yellowAccent,width: 5),
                          color: Color.fromARGB(200,185, 15, 25),
                            boxShadow: [
                            BoxShadow(
                              color: Colors.white,
                              offset: Offset(0,0),
                              blurRadius: 3
                            )
                          ]
                        ),
                        child: Center(
                          child: Text('开始游戏',style: TextStyle(fontWeight: FontWeight.w900,fontSize: 20,color: Colors.white),),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30,),
                  GestureDetector(
                    onTap: (){
                        Tor(Bank(), context);
                    },
                    child: SlideTransition(
                      position: _animation,
                      child: Container(
                        width: 280,
                        height: 60,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.yellowAccent,width: 5),
                            color: Color.fromARGB(200,185, 15, 25),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.white,
                                  offset: Offset(0,0),
                                  blurRadius: 3
                              )
                            ]
                        ),
                        child:
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.account_balance,color: Colors.white,),
                              Text('银行',style: TextStyle(fontWeight: FontWeight.w900,fontSize: 20,color: Colors.white),),
                            ],
                          )
                        ),
                    ),
                  ),
                  SizedBox(height: 30,),
                  GestureDetector(
                    onTap: (){
                      showDialog(
                          barrierDismissible: false,
                          context: context, builder: (ctx){
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 320,
                              height: 540,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.yellow,width: 6),
                                color: Color.fromARGB(200,185, 15, 25),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey,
                                    offset: Offset(0,0),
                                    blurRadius: 4
                                  )
                                ]
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(width: 50,),
                                      Text('游戏介绍',style: TextStyle(fontSize: 20,color: Colors.white,decoration: TextDecoration.none,fontWeight: FontWeight.w600),),
                                      IconButton(onPressed: (){
                                        Navigator.pop(context);
                                      }, icon: Icon(Icons.clear,color: Colors.white,))
                                    ],
                                  ),
                                  Text('「下注」',style: TextStyle(fontSize: 14,color: Colors.white,decoration: TextDecoration.none,fontWeight: FontWeight.w900),),
                                  Text('    看牌之前可以盲下注，这决定了你会得到或者失去多少钱',style: TextStyle(fontSize: 14,color: Colors.black,decoration: TextDecoration.none),),
                                  Text('「加倍」',style: TextStyle(fontSize: 14,color: Colors.white,decoration: TextDecoration.none,fontWeight: FontWeight.w900)),
                                  Text('    在拿牌之前可以选择加倍，按照倍数会加倍得到或者失去钱',style: TextStyle(fontSize: 14,color: Colors.black,decoration: TextDecoration.none)),
                                  Text('「拿牌」',style: TextStyle(fontSize: 14,color: Colors.white,decoration: TextDecoration.none,fontWeight: FontWeight.w900)),
                                  Text('    在拿牌之后将无法加倍，按照场上牌的数字之和计算你的分数',style: TextStyle(fontSize: 14,color: Colors.black,decoration: TextDecoration.none)),
                                  Text('「21点」',style: TextStyle(fontSize: 14,color: Colors.white,decoration: TextDecoration.none,fontWeight: FontWeight.w900)),
                                  Text('    你场上的牌的数字之和大于21即爆，算做你失败',style: TextStyle(fontSize: 14,color: Colors.black,decoration: TextDecoration.none)),
                                  Text('「出牌」',style: TextStyle(fontSize: 14,color: Colors.white,decoration: TextDecoration.none,fontWeight: FontWeight.w900)),
                                  Text('    当你觉得分数足够可以随时选择出牌，然后等待对手出牌结算，谁分数大即胜利',style: TextStyle(fontSize: 14,color: Colors.black,decoration: TextDecoration.none)),
                                  Text('「分数」',style: TextStyle(fontSize: 14,color: Colors.white,decoration: TextDecoration.none,fontWeight: FontWeight.w900)),
                                  Text('    JQK分别计算10点，2-9数字则对于数字点数，A可以计算为11点或1点',style: TextStyle(fontSize: 14,color: Colors.black,decoration: TextDecoration.none)),
                                  Text('「界面」',style: TextStyle(fontSize: 14,color: Colors.white,decoration: TextDecoration.none,fontWeight: FontWeight.w900)),
                                  Text('    主页右上角上下分别对应你的现金和你的存款',style: TextStyle(fontSize: 14,color: Colors.black,decoration: TextDecoration.none)),
                                SizedBox(height: 20,),
                                  Center(
                                  child: Text('Tips:兴许你需要去银行逛逛',style: TextStyle(fontSize: 14,color: Colors.white,decoration: TextDecoration.none)),
                                )
                                ],
                              ),
                            )
                          ],
                        );
                      });
                    },
                    child: SlideTransition(
                      position: _animation,
                      child: Container(
                          width: 280,
                          height: 60,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.yellowAccent,width: 5),
                              color: Color.fromARGB(200,185, 15, 25),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.white,
                                    offset: Offset(0,0),
                                    blurRadius: 3
                                )
                              ]
                          ),
                          child:
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.message_outlined,color: Colors.white,),
                              Text('游戏介绍',style: TextStyle(fontWeight: FontWeight.w900,fontSize: 20,color: Colors.white),),
                            ],
                          )
                      ),
                    ),
                  ),
                  SizedBox(height: 140,),
                  Center(
                    child: Text('0.0.1 ©️已经困了',style: TextStyle(color: Colors.white),),
                  )
                ],
              )
            ],
          ),
        ],
      )
    );
  }
}
