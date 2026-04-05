import 'package:flutter/material.dart';
import 'package:power3d/power3d.dart';

class DViewer extends StatefulWidget {
  DViewer({Key? key}) : super(key: key);

  @override
  _DViewerState createState() => _DViewerState();
}

class _DViewerState extends State<DViewer> {
  final _controller = Power3DController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Power3D.fromAsset(
        'assets/Drone.glb',
        controller: _controller,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _controller.resetView(),
        child: Icon(Icons.refresh),
      ),
    );
  }
}