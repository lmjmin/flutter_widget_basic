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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('배치 관련 위젯 실습'),

            //Center : 위젯을 가운데로 배치하는 위젯
            Center(
              child: Text(
                'Hello World!',
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ),

            Center(
              child: Image.asset('images/dog.jpg',width: 100,height: 100,),
              
            ),

            //Row : 위젯을 가로로 배치하는 위젯
            Row(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.red,
                ),
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.green,
                ),
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.blue,
                ),
              ],
            ),

            //Column: 위젯을 새로로 배치하는 역할
            Column(
              children: [
                Container(width: 100, height: 100,color: Colors.yellow,),
                Container(width: 100, height: 100,color: Colors.orange,),
                Container(width: 100, height: 100,color: Colors.green,),
              ],
            ),

            //Row/Column 응용
            Row(
              children: [
                Column(
                  children: [
                    Text('강아지'),
                    Image.asset('images/dog.jpg',width: 50,height: 50,),
                  ],
                ),
                Column(
                  children: [
                    Text('돼지'),
                    Image.asset('images/page1.jpg',width: 50,height: 50,),
                  ],
                ),
                Column(
                  children: [
                    Text('눈'),
                    Image.asset('images/snow.jpg',width: 50,height: 50,),
                  ],
                ),
              ],
            ),

            Container(
              width: 400,
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(width: 1)
              ),
              child: Row(
                // 정렬 속성들 정리 해야함
                mainAxisAlignment: MainAxisAlignment.center, // 가운데 정렬, Row의 기본 정렬 방향은 가로, 따라서 mainAxis는 가로 방향
                crossAxisAlignment: CrossAxisAlignment.stretch, // Row의 기본 정렬 방향은 가로, 따라서 crossAxis는 세로 방향

                children: [
                  Container(width: 50,height: 50,color: Colors.red,),
                  Container(width: 50,height: 50,color: Colors.green,),
                  Container(width: 50,height: 50,color: Colors.blue,),
                ],
              ),
              
              
            ),
            //Stack: 위젯을 겹쳐서 배치하는 위젯
            Stack(
              alignment: Alignment.topRight, // 다양한 설정 값으로 확인 할것!
              children: [
                Container(width: 150,height: 150,color: Colors.red,),
                Container(width: 100,height: 100,color: Colors.yellow,),
                Container(width: 50,height: 50,color: Colors.green,),
              ],
            ),

            //IndexedStack : 위젯을 겹쳐서 배치 하고 인덱스로 화면 전환 하는 위젯
            IndexedStack(
              index: 0, // 인덱스 번호를 바꿔가며 확인 할것!
              children: [
                Text('첫번째 텍스트 위젯',style: TextStyle(fontSize: 32),),
                Text('두번째 텍스트 위젯',style: TextStyle(fontSize: 32),),
                Text('세번째 텍스트 위젯',style: TextStyle(fontSize: 32),)
              ],
            )
            

          ],
        ),
      ),
    );
  }
}