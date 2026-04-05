import 'package:flutter/material.dart';

import 'enums/drawingSource.dart';

class Drawing {
  final String name;
  final String path;
  final DrawingSource source;
  final DateTime createTime;

  Drawing({
    required this.name,
    required this.path,
    required this.source,
    DateTime? createTime,
  }) : createTime = createTime ?? DateTime.now();


  static List<Drawing> drawings = [
    Drawing(
      name: '图纸1',
      path: '/path/to/drawing1',
      source: DrawingSource.local,
    ),
    Drawing(
      name: '图纸2',
      path: '/path/to/drawing2',
      source: DrawingSource.network,
    ),
    Drawing(
      name: '图纸3',
      path: '/path/to/drawing3',
      source: DrawingSource.local,
    ),
    Drawing(
      name: '图纸4',
      path: '/path/to/drawing4',
      source: DrawingSource.network,
    ),
    Drawing(
      name: '图纸5',
      path: '/path/to/drawing5',
      source: DrawingSource.local,
    ),
  ];
 }
