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
          crossAxisAlignment: CrossAxisAlignment.start, // 이거 안하면 기본이 가운데 정렬임
          children: [
            Text('위치 설정 관련 위젯 실습'),

            // Align : 자식 위젯을 부모 위젯에서 정렬 시키는 위젯
            Container(
              width: double.infinity, //가로폭 100%
              height: 200,
              color: Colors.blue.withValues(alpha: 0.5), // 투명도
              child: Align( //Align 위젯으로 감싸져 있음
                alignment: Alignment.topCenter, // 정렬값을 바꿔가면서 확인 할 것!
                child: Container(
                  width: 100,
                  height: 100,
                  color: Colors.red,
                  child: Center(child: Text('Align')),
                ),
              ),
            ),

            //FractionalOffset
            Container(
              width: double.infinity, //가로폭 100%
              height: 200,
              color: Colors.green.withValues(alpha: 0.5), 
              child: Align( 
                alignment: FractionalOffset(0.5, 0.5),  // 좌표값 조정, (0,0) :왼쪽 상단, (1,1): 오른쪽 하단, (0.5,0.5): 중간
                child: Container(
                  width: 100,
                  height: 100,
                  color: Colors.red,
                  child: Center(child: Text('Align')),
                ),
              ),
            ),

            //Positioned : 부모 컨테이너의 위치 값으로 배치 , 반드시 Stack 위젯 하위에서 사용됨
            Container(
              width: double.infinity,
              height: 200,
              color: Colors.yellow.withValues(alpha: 0.5),
              child: Stack(
                children: [
                  Positioned(
                    left: 20,
                    top: 20,
                    child: Container(
                      width: 50,
                      height: 50,
                      color: Colors.red,
                    ),
                  ),
                  Positioned(
                    right: 21,
                    bottom: 20,
                    child: Container(
                      width: 50,
                      height: 50,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}