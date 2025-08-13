import 'package:flutter/material.dart';
import 'package:flutterpractice/ScreenA.dart';
import 'package:flutterpractice/ScreenB.dart';
import 'package:flutterpractice/ScreenC.dart';
import 'package:fluttertoast/fluttertoast.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  // @override
  // Widget build(BuildContext context){
  //   return MaterialApp(
  //     initialRoute: '/', routes: {
  //       '/'  : (context) => ScreenA(),
  //       '/b' : (context) => ScreenB(),
  //       '/c' : (context) => ScreenC()
  //   },
  //   );
  // }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(  //TODO: Material Design 규칙을 적용해 주는 최상위 스타일 위젯. 전체 스타일 프레임
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(

          primarySwatch: Colors.blue,
        ),

        home: ScreenA()
      //FirstPage()
      //MyPage3()
      //MyPage2()
      //MyPage(),
      //Grade()
    );
  }

}

//==============================================================================================================


//todo: context가 메테리얼의 자식이 아니다. context는 Test 위젯에서 온것. Material에 대한 정보가 없다.
/*class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Center(
        child: ElevatedButton(
          child: Text('GotoAScreen'),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ScreenA())),
        ),
      ),
    );
  }
}*/


//===============================================================================================================

//todo: push함수가 Material앱 위젯의 child위젯의 컨텍스트를 사용하게 하는 방법
/*class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TestPage()
    );
  }
}

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {  //메테리얼의 자식인 TestPage()의 컨텍스트를 사용하는것이기에 네비게이터 라우트에 접근가능하다.
    return Center(
      child: ElevatedButton(
        child: Text('GotoAScreen'),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ScreenA())),
      ),
    );
  }
}*/
//====================================================================================================================


//todo: Material앱 위젯밑에서 새로운 컨텍스트를 할당해준다.

class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Builder(  //MaterialApp 자식의 빌더 위젯의 컨텍스트를 사용하는것이라서 라우트로 인식되어 푸쉬를 통해 쌓을수 있음.
          builder: (context) {
            return Center(
              child: ElevatedButton(
                child: Text('GotoAScreen'),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ScreenA())),
              ),
            );
          }
      ),
    );
  }
}


//=============================================================


/*
  @override
  Widget build(BuildContext context) {
    return MaterialApp(  //TODO: Material Design 규칙을 적용해 주는 최상위 스타일 위젯. 전체 스타일 프레임
         debugShowCheckedModeBanner: false,
         title: 'Flutter Demo',
         theme: ThemeData(

           primarySwatch: Colors.blue,
         ),

      home: ScreenA()
        //FirstPage()
        //MyPage3()
        //MyPage2()
      //MyPage()
      //Grade()
    );
  }
}
*/

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('First Page'),
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){
            return SecondPage();
          }));
        }, child: Text('Go to the Second Page')),
      )
    );
  }
}

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Second Page'),
      ),
      body: Center(
        child: ElevatedButton(
          child: Text('Go to the First Page'),
          onPressed: (){
              Navigator.pop(ctx);
          },
        ),
      ),
    );
  }
}


class MyPage3 extends StatelessWidget {
  const MyPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: SafeArea(child: Center(
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.center, 이거 대신 아래와 같이 할 수도
          //mainAxisSize: MainAxisSize.min,
          //crossAxisAlignment: CrossAxisAlignment.stretch, //최대한 가로로 넓게
          mainAxisAlignment: MainAxisAlignment.spaceEvenly, // 각 요소가 일정 간격 떨어져있음
          children: [
            Container(
              width: 100,
              height: 100,
              color: Colors.white,
              child: Text('Container 1'),
            ),
            Container(
              width: 100,
              height: 100,
              color: Colors.blue,
              child: Text('Container 2'),
            ),
            Container(
              width: 100,
              height: 100,
              color: Colors.red,
              child: Text('Container 3'),
            ),
          ],


        ),
      )),
    );
  }
}


class MyPage2 extends StatelessWidget {
  const MyPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Toast Message'),
        centerTitle: true,
      ),
      body: Center(
        child: TextButton(onPressed: (){
          flutterToast();
        }, child: Text('Toast', style: TextStyle(color: Colors.black),),
        style: TextButton.styleFrom(
          backgroundColor: Colors.blueAccent
        ),
        ),
      ),
    );
  }
}

void flutterToast(){
  Fluttertoast.showToast(msg: 'Flutter',
  gravity: ToastGravity.SNACKBAR,
  backgroundColor: Colors.redAccent,
  fontSize: 20,
  textColor: Colors.white,
    toastLength: Toast.LENGTH_SHORT
  );
}

class MyPage extends StatelessWidget {
  const MyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Appbar icon menu'),
        centerTitle: true,
        elevation: 0.0,

        // leading: IconButton(onPressed: (){ //leading 있으면 drawer 작동안함
        //   print('click');
        // }, icon: Icon(Icons.menu)),
        //
        actions: [
          IconButton(onPressed: (){

          }, icon: Icon(Icons.shopping_cart)),
          IconButton(onPressed: (){

          }, icon: Icon(Icons.search)),

        ],
      ),

      drawer: Drawer(
        child: ListView(  //화면에 다 안 보이면 자동으로 스크롤
          padding: EdgeInsets.zero,
          children: <Widget>[
            UserAccountsDrawerHeader(
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage('assets/asd.jpg'),
                  backgroundColor: Colors.white,
                ),
                otherAccountsPictures: [
                  CircleAvatar(
                    backgroundImage: AssetImage('assets/as.jpg'),
                    backgroundColor: Colors.white,
                  ),

                ],
                accountName: Text('Park'), accountEmail: Text('sawq8231@naver.com'),
                onDetailsPressed: (){
                  print('arrow is clicked');
                },
                decoration: BoxDecoration(
                  color: Colors.red[200],
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(40),
                    bottomLeft: Radius.circular(40)
                  )
                ),
            ),

            ListTile(
              leading: Icon(Icons.home, color: Colors.grey[850],),
              title: Text('Home'),
              onTap: (){
                print('Setting is clicked');
              },
              trailing: Icon(Icons.add),
            ),
            ListTile(
              leading: Icon(Icons.settings, color: Colors.grey[850],),
              title: Text('Setting'),
              onTap: (){
                print('Setting is clicked');
              },
              trailing: Icon(Icons.add),
            ),
            ListTile(
              leading: Icon(Icons.question_answer, color: Colors.grey[850],),
              title: Text('question_answer'),
              onTap: (){
                print('question_answer is clicked');
              },
              trailing: Icon(Icons.add),
            ),


          ],
        ),
      ),
      body: Builder(builder: (BuildContext ctx){  //todo: 근데 이거 빌더위젯없어도 되긴함 , 빌더위젯을 통해 빌드 함수를 호출하여 현재 위치정보를 새롭게 가져오는 원리인것임
        return Center(
          child: TextButton(onPressed: (){
            ScaffoldMessenger.of(ctx).showSnackBar(
              SnackBar(content: Text('hello'), backgroundColor: Colors.teal,
              duration: Duration(milliseconds: 1000),
              )
            );
          }, child: Text('Show me', style: TextStyle(color: Colors.white),

          ),
          style: TextButton.styleFrom(
            backgroundColor: Colors.red
          ),
          ),
        )

        ;
      })
    );
  }
}

class Grade extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.amber,
      appBar: AppBar(
        title: Text('BBANTO'),
        backgroundColor: Colors.amber[700],
        centerTitle: true,
        elevation: 0.0,
      ),
      body: Padding(
          padding: EdgeInsets.fromLTRB(30.0, 40.0, 0.0, 0.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Center(
                child: CircleAvatar(
                  backgroundImage: const AssetImage('assets/asd.jpg'),
                  radius: 60.0,
                ),
              ),
              Divider(
                height: 60.0, //diver 위아래 합쳐서 60이라는것 굵기 아님
                color: Colors.grey[850],
                thickness: 0.5, //선굵기
                endIndent: 30.0,  //어느정도 끝에서 선이 떨어져야 하는가
              ),

              Text('NAME',
              style: TextStyle(
                color: Colors.white,
                letterSpacing: 2.0//글자사이간격
              )),
              SizedBox(
                height: 10.0,
              ),
              Text('BBANTO',
              style: TextStyle(
                color: Colors.white,
                letterSpacing: 2.0,
                fontSize: 28.0,
                fontWeight: FontWeight.bold
              ),
              ),
              SizedBox(
                height: 30.0,
              ),
              Text('BBANTO power level',
                  style: TextStyle(
                      color: Colors.white,
                      letterSpacing: 2.0//글자사이간격
                  )),
              SizedBox(
                height: 10.0,
              ),
              Text('14',
                style: TextStyle(
                    color: Colors.white,
                    letterSpacing: 2.0,
                    fontSize: 28.0,
                    fontWeight: FontWeight.bold
                ),),
              SizedBox(
                height: 30.0,
              ),
              Row(
                children: <Widget>[
                  Icon(Icons.check_circle_outline),
                  SizedBox(
                    width: 10.0,
                  ),
                  Text('using lightsaber',
                  style: TextStyle(
                    fontSize: 16.0,
                    letterSpacing: 1.0
                  ),
                  ),
                ],
              )
              ,Row(
                children: <Widget>[
                  Icon(Icons.check_circle_outline),
                  SizedBox(
                    width: 10.0,
                  ),
                  Text('face hero tattoo',
                    style: TextStyle(
                        fontSize: 16.0,
                        letterSpacing: 1.0
                    ),
                  ),
                ],
              ),
              Row(
                children: <Widget>[
                  Icon(Icons.check_circle_outline),
                  SizedBox(
                    width: 10.0,
                  ),
                  Text('fire flames',
                    style: TextStyle(
                        fontSize: 16.0,
                        letterSpacing: 1.0
                    ),
                  ),
                ],
              ),
              Center(
                child: CircleAvatar(
                  backgroundImage: AssetImage('assets/asd.jpg'),
                  radius: 40.0,
                  backgroundColor: Colors.amber,
                ),
              )
            ]
          ),
      ),
    );
  }
}
