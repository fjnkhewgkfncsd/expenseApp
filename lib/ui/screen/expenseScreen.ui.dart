import 'package:flutter/material.dart';
import '../widgets/expenseList.screen.dart';
class MyApp extends StatelessWidget {

  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false ,
      home : Scaffold(
        appBar : AppBar(
          title : Text("Expense App"),
          backgroundColor: Colors.blue,
          actions: [
            IconButton(
              icon: Icon(Icons.add),
              onPressed: () {
                // Action for adding a new expense
              },
            )
          ],
        ),
        body : Container(
          color: Colors.blue[200],
          child: Padding(
            padding : EdgeInsets.symmetric(horizontal: 8, vertical: 20),
            child : ExpenseList()
          ),
        )
      )
    );
  }
}