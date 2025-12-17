import 'package:flutter/material.dart';

class Detailsscreen extends StatelessWidget {
  final String imgurl;
  final String desc;
  const Detailsscreen({super.key, required this.imgurl, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Details')),
      body: Column(
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(),
            child: Image.network(imgurl, fit: BoxFit.cover),
          ),
          Text(desc, maxLines: 12, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
