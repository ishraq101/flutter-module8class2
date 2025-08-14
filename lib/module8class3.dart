import 'package:flutter/material.dart';

class module8class3 extends StatelessWidget {
  const module8class3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Module8class3"),
        backgroundColor: Colors.red.shade100,

      ),
      body: GridView.count(
        crossAxisCount: 5,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        children: [
          Container(
            color: Colors.red,
            height: 20,
            width: 20,
          ),
          Container(
            color: Colors.blueGrey,
            height: 20,
            width: 20,
          ),
          Container(
            color: Colors.pinkAccent,
            height: 20,
            width: 20,
          ),
          Container(
            color: Colors.purple,
            height: 20,
            width: 20,
          ),
          Container(
            color: Colors.red,
            height: 20,
            width: 20,
          ),
          Container(
            color: Colors.greenAccent,
            height: 20,
            width: 20,
          ),
          Container(
            color: Colors.blueGrey,
            height: 20,
            width: 20,
          ),
          Container(
            color: Colors.green,
            height: 20,
            width: 20,
          ),

          ...List.generate(5, (index) {
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            color: Colors.redAccent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(Icons.phone_android_rounded,size: 60,color: Colors.white,),
            Text("cash out",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
            ),),
          SizedBox(
        height: 10,
    ),

    ],
          ),
          );
          }
          ),

        ],

      ) ,

    );
  }
}
