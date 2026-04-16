import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MyApp());
}
class MyApp extends StatelessWidget{

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter 레이아웃 위젯'),
        ),
        body: Column(
          children: [
            Text('크기설정 관련 위젯 실습'),
            // IntrinsicWidth : 같은 배치 관계에서 너비가 가장 큰 위젯 너비 크기로 일괄 설정
            Container(
              color: Colors.amber, // 배경 설정?
              child: IntrinsicWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, //stretch : 크기를 늘리는 거
                  children: [
                    Container(width: 150,height: 120,color: Colors.red,child: Center(child: Text('A'),),),
                    Container(width: 300,height: 120,color: Colors.blue,child: Center(child: Text('B'),),),
                    Container(width: 100,height: 120,color: Colors.green,child: Center(child: Text('C'),),),
                  ],
                ),
              ),
            ),
            
            // IntrinsicHeight : 깉은 배치관계에서 높이가 가장 큰 위젯 높이로 일괄 설정
             Container(
              color: Colors.amber, // 배경 설정?
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch, //stretch : 크기를 늘리는 거
                  children: [
                    Container(width: 100,height: 50,color: Colors.red,child: Center(child: Text('A'),),),
                    Container(width: 100,height: 120,color: Colors.blue,child: Center(child: Text('B'),),),
                    Container(width: 100,height: 150,color: Colors.green,child: Center(child: Text('C'),),),
                  ],
                ),
              ),
            ),

            //ConstrainedBox : 최소/ 최대 범위를 제한해서 위젯 크기 설정 위젯
            ConstrainedBox(
              constraints:BoxConstraints(
                minWidth: 100,
                maxWidth: 200,
                minHeight: 50,
                maxHeight: 100
              ),
              child: Container(
                color: Colors.teal,
                width: 500,
                height: 100,
                child: Center(
                  child: Text('Constraint Box'),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}