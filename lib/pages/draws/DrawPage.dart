import 'package:flutter/material.dart';

import '../../comps/3DViwer.dart';
import '../../comps/DrawingListItem.dart';
import '../../models/drawing.dart';
import '../../models/enums/drawingSource.dart';

class DrawPage extends StatefulWidget {
  DrawPage({Key? key}) : super(key: key);

  @override
  _DrawPageState createState() => _DrawPageState();
}

class _DrawPageState extends State<DrawPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('我的图纸')),
      body: ListView.builder(
        itemBuilder: (context, index) => DrawingListItem(
          drawing: Drawing.drawings[index],
        ),
        itemCount: 4,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }
}
