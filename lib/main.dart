import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Profile Card App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  var isim = "Furkan";
  var yas = 27;
  var meslek = "Software Engineer";
  var textStyle = TextStyle(fontSize: 24, fontWeight: FontWeight.w400, color: Colors.white);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(widget.title, style: TextStyle(color: Colors.white),),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Card(
            margin:  EdgeInsets.only(top: 150),
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.account_circle, size: 100, color: Colors.deepPurple),
                  SizedBox(height: 10),
                  Text("İsim: $isim", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w400, color: Colors.black,)),
                  Text("Yaş: $yas", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w400, color: Colors.black)),
                  Text("Meslek: $meslek", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w400, color: Colors.black)),
                ],
              ),
            ),
          ),
        ],
      ),

      backgroundColor: Colors.deepPurple,
    );
  }
}
