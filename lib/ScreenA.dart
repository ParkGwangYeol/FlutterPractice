import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'ScreenA.dart';

class ScreenA extends StatelessWidget {
  const ScreenA({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ScreenA'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, '/b');
            }, child: Text('Go to ScreenB'), style: ElevatedButton.styleFrom(backgroundColor: Colors.red)),
            ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, '/c');
            }, child: Text('Go to ScreenC'), style: ElevatedButton.styleFrom(backgroundColor: Colors.red)),
          ],
        ),
      ),
    );
  }
}

