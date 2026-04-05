import 'package:ddview/pages/draws/DrawPage.dart';
import 'package:ddview/pages/settings/SettingPage.dart';
import 'package:flutter/material.dart';

class Index extends StatefulWidget {
  Index({Key? key}) : super(key: key);

  @override
  _IndexState createState() => _IndexState();
}

class _IndexState extends State<Index> {
  int currentIndexCurrentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true
      ),
      home: Scaffold(

        body: IndexedStack(index: currentIndexCurrentIndex, children: [
          Container(child: DrawPage()),
          Container(child: SettingPage()),
        ]),
        bottomNavigationBar: BottomNavigationBar(

          onTap: (index){
            setState(() {
              currentIndexCurrentIndex = index;
              print(index);
            });
          },
          currentIndex: currentIndexCurrentIndex,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.draw), label: '图纸'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: '设置'),

          ],
        ),
      ),
    );
  }
}
