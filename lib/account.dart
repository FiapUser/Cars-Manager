import 'package:flut/functions/catego.dart';
import 'package:flut/functions/setget.dart';
import 'package:flut/vars.dart';
import 'package:flut/widgets/btnicon.dart';
import 'package:flut/widgets/icon.dart';
import 'package:flut/widgets/text.dart';
import 'package:flutter/material.dart';


class account extends StatelessWidget {
  const account({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.blue[700],
          title: Text(
            "Categoria da sua Conta",
            style: TextStyle(
              color: Colors.cyan[300],
            ),
          ),
          centerTitle: true,          
        ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(20),
            child: Container(
             alignment: Alignment.center,
              child: Column(
                children: [
                  Iconss(context, colorGET()),
                  Tex(context, resClient)
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: Colors.blue[700],
          child: Padding(
            padding: EdgeInsetsGeometry.all(10),
            child: Row(
              children: [
                Spacer(flex: 2),
                btnIcon(context, (){
                }, Icons.home),
                Spacer(flex: 2),
                btnIcon(context, (){
                }, Icons.account_circle),
                Spacer(flex: 2),
              ],
            ),
          ),
        )
      );
  }
}