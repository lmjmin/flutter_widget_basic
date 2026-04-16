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
            title: Text("Flutter 기본 위젯 실습"),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("2. 이미지, 아이콘 위젯"),
              // 이미지 에셋 등록 성정
              // pubspec.yaml --> flutter주석 해재후 images경로 입력
              // assets:
              // - images/

              Image.asset(
                'images/dog.jpg',
                width: 100,
                height: 100,
              ),
               Image.asset(
                'images/page1.jpg',
                width: 200,
                height: 200,
                fit: BoxFit.fill,
              ),
              Image.asset(
                'images/rain.jpg',
                width: 200,
                height: 200,
                repeat: ImageRepeat.repeatX,
              ),
              Row(
                children: [
                    Image.network(
                      'https://picsum.photos/id/236/200/300',
                      width: 100,
                      height: 100,
                    ),
                    Image.network(
                      'https://picsum.photos/id/237/200/300',
                      width: 100,
                      height: 200,
                    ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.home,
                    size: 100,
                    color: Colors.red,
                  ),
                  Icon(
                    Icons.access_alarm,
                    size: 100,
                    color: Colors.blue,
                  ),Icon(
                    Icons.face,
                    size: 100,
                    color: Colors.green,
                  )
                ],
              )

            ],
          ),
        ),
      );
    }

}