import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter 나머지 위젯'),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Flutter 위젯 실습'),

            //Expanded : 비율로 크기 설정하는 위젯
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 100,
                    color: Colors.red,
                  ),
                ),
                 Expanded(
                  flex: 1,
                  child: Container(
                    height: 100,
                    color: Colors.blue,
                  ),
                ),
                 Expanded(
                  flex: 3,
                  child: Container(
                    height: 100,
                    color: Colors.green,
                  ),
                ),
              ],
            ),

            //Card
            Card(
              elevation: 5, //그림자 두께
              color: Colors.yellow,// 배경색
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)
              ),
              margin: EdgeInsets.all(16),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text('제목'),
                    Text('내용')
                  ],
                ),
                ),
            ),

            //Spacer : 빈공간 추가 위젯
            Row(
              children: [
                Icon(Icons.html,size: 50,),
                Spacer(),
                Icon(Icons.css,size: 50,),
                Spacer(flex: 2,),
                Icon(Icons.javascript,size: 50,),
              ],
            ),

            //SizedBox : 위젯의 폭과 높이를 지정해 두 위젯 사이에 여백을 만드는 위젯
            SizedBox(
              width: 300,
              height: 100,
              child: Container(
                color: Colors.blue,
              ),
            ),

            // SingleChildScrollView : 가로 세로 스크롤 위젯
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,// 가로방향 스크롤
              child: Row(
                children: [
                  Container(
                    width: 400,
                    height: 200,
                    color: Colors.red,
                  ),
                  Container(
                    width: 400,
                    height: 300,
                    color: Colors.blue,
                  ),Container(
                    width: 200,
                    height: 200,
                    color: Colors.green,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

}