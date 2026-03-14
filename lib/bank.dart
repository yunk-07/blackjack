import 'package:blackjack/main.dart';
import 'package:blackjack/window.dart';
import 'package:flutter/material.dart';

class Bank extends StatefulWidget {
  const Bank({super.key});

  @override
  State<Bank> createState() => _BankState();
}

class _BankState extends State<Bank> with SingleTickerProviderStateMixin{

  var mymoney;
  var mybank;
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


  void daikuan(int num){
    read();
    print(mymoney);
    int newMoney = int.parse(mymoney) + num;
    print(newMoney);
    save(newMoney);

    int newbank = int.parse(mybank) - num;
    bank_save(newbank);
    read();
    setState(() {
    });
  }

  void huankuan(){
    if(int.parse(mymoney)<=1000){
      showWindow('你的钱呢？', context);
    }else{
      read();
      int huan = int.parse(mymoney) - 1000;
      int newbank = int.parse(mybank) + huan;
      save(1000);
      bank_save(newbank);
      showWindow('你还了$newbank', context);
      read();
      setState(() {
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    read();

    setState(() {
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(200, 139, 88, 85),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(200, 139, 88, 85),
        centerTitle: true,
        title: Text('你还有家人你还有朋友啊银行',style: TextStyle(fontWeight: FontWeight.w900,color: Colors.white),),
        leading: IconButton(
          onPressed: (){
            Tor(MyHomePage(), context);
          },
          icon: Icon(Icons.keyboard_arrow_left_outlined,color: Colors.white,size: 40,),
        ),
      ),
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
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text('现金：${mymoneyText}',style: TextStyle(fontWeight: FontWeight.w900,color: Colors.yellowAccent,fontSize: 20),),
                  Text('存款：${mybankText}',style: TextStyle(fontWeight: FontWeight.w900,color: Colors.yellowAccent,fontSize: 20),),
                ],
              ),
              GestureDetector(
              onTap: (){
                daikuan(5000);
                showWindow('已取五千', context);
              },
                child: Container(
                  height: 100,
                  margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white,
                        offset: Offset(0,0),
                        blurRadius: 2
                      )
                    ]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(Icons.shopify_outlined,color: Colors.white,size: 60,),
                          Text('小贷一手5000¥',style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.w900),)
                        ],
                      )
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: (){
                  daikuan(10000);
                  showWindow('已取一万', context);
                },
                child: Container(
                  height: 100,
                  margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.white,
                            offset: Offset(0,0),
                            blurRadius: 2
                        )
                      ]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(Icons.shopify_outlined,color: Colors.white,size: 60,),
                          Text('中贷一手10000¥',style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.w900),)
                        ],
                      )
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: (){
                  daikuan(20000);
                  showWindow('已取两万', context);
                },
                child: Container(
                  height: 100,
                  margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.white,
                            offset: Offset(0,0),
                            blurRadius: 2
                        )
                      ]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(Icons.shopify_outlined,color: Colors.white,size: 60,),
                          Text('大贷一手20000¥',style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.w900),)
                        ],
                      )
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: (){
                  daikuan(100000);
                  showWindow('已取十万', context);
                },
                child: Container(
                  height: 100,
                  margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                      color: Colors.deepOrange,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.white,
                            offset: Offset(0,0),
                            blurRadius: 2
                        )
                      ]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(Icons.shopify_outlined,color: Colors.white,size: 60,),
                          Text('来波大的100000¥',style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.w900),)
                        ],
                      )
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: (){
                  daikuan(1000000);
                  showWindow('已取一百万', context);
                },
                child: Container(
                  height: 100,
                  margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                      color: Colors.purple,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.white,
                            offset: Offset(0,0),
                            blurRadius: 2
                        )
                      ]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(Icons.shopify_outlined,color: Colors.white,size: 60,),
                          Text('梭哈艺术1000000¥',style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.w900),)
                        ],
                      )
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: (){
                  daikuan(10000000);
                  showWindow('已取一千万', context);
                },
                child: Container(
                  height: 100,
                  margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.white,
                            offset: Offset(0,0),
                            blurRadius: 2
                        )
                      ]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(Icons.shopify_outlined,color: Colors.white,size: 60,),
                          Text('赌徒专属10000000¥',style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.w900),)
                        ],
                      )
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: (){
                  huankuan();
                },
                child: Container(
                  height: 100,
                  margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                      color: Colors.pinkAccent,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.white,
                            offset: Offset(0,0),
                            blurRadius: 2
                        )
                      ]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(Icons.shopping_basket_outlined,color: Colors.white,size: 60,),
                          Row(
                            children: [
                              Text('我会还清一切的',style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.w900),),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      )
    );
  }
}
