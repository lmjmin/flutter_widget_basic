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
          title: Text('Flutter 제스처 위젯'),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('제스처 위젯 실습'),

            //텍스트 버튼
            TextButton(
              onPressed: () {
                print('텍스트 버튼 클릭');
              }, 
              child: Text('텍스트 버튼')
              ),
            // Outlined 버튼
              OutlinedButton(
                onPressed: () {
                  print('OutlinedButton click');
                },
                child: Text('OutlinedButton'),
              ),

              //Elevated 버튼
              ElevatedButton(
                onPressed: () {
                  print('Elevate 클릭!');
                },
                child: Text('Elevated Button!'),
              ),

              //
              IconButton(
                onPressed: (){
                  print('Icon 버튼 클릭!');
                }, 
                icon: Icon(Icons.home)
              ),

              // GestureDetector : 위젯에 제스터 감지하는 위젯
              GestureDetector(
                onTap: () {
                  print('on tap!');
                },
                onDoubleTap: () {
                  print('onDoubleTap!');
                },
                onLongPress: () {
                  print('onLongPress!');
                },
                child: Container(
                  width: 200,
                  height: 200,
                  color: Colors.amber,
                ),
              ),
          ],
        ),
        //floatingActionButton : Scaffold 위젯 속성, 오른쪽 하단 버튼
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print('floatingAction 버튼 클릭!');
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}