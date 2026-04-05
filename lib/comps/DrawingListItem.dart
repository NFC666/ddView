import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/drawing.dart';
import '../models/enums/drawingSource.dart';

class DrawingListItem extends StatefulWidget {
  final Drawing drawing;

  const DrawingListItem({Key? key, required this.drawing}) : super(key: key);

  @override
  State<DrawingListItem> createState() => _DrawingListItemState();
}

class _DrawingListItemState extends State<DrawingListItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8.0),
      child: Card(
        child: ListTile(
          onTap: () {},
          trailing: Icon(Icons.keyboard_arrow_right_outlined),
          leading: widget.drawing.source == DrawingSource.local
              ? Icon(Icons.file_open)
              : Icon(Icons.web),
          title: Text(widget.drawing.name),
          subtitle: Text(widget.drawing.createTime.toString()),
        ),
      ),
    );
  }
}