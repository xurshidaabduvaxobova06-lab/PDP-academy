import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const App1()),
      );
    }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white,
        body: Center(
          child: Lottie.asset("assets/search.json", height: 200, width: 400,),

        ),
    );
  }
}
class App1 extends StatelessWidget {
  const App1({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(backgroundColor: Colors.white,
        body: Center(
          child: Column(
            children: [
              Padding(padding: EdgeInsets.all(8),
              child: Text (" Registration Page", style: TextStyle(color: Colors.black12,
             fontSize:10, fontWeight: FontWeight.normal,),), ),
        Padding(padding: EdgeInsets.all(70)),
       Column(
         children: [Container(
           height: 40, width: 300, decoration: BoxDecoration(
             borderRadius: BorderRadius.circular(10), color: Colors.white70, ),
           child:TextField(decoration: InputDecoration(hintText: "Familya",
             hintStyle: TextStyle(color: Colors.black38, fontSize: 15), border:
           OutlineInputBorder(borderRadius: BorderRadius.circular(10)),),style:
           TextStyle(color: Colors.black, fontWeight: FontWeight.normal, fontSize: 15),),

       ),

        Padding(padding: EdgeInsets.all(15)),
        Column(
            children: [Container(
              height: 40, width: 300, decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: Colors.white70, ),
              child:TextField(decoration: InputDecoration(hintText: "Ism",
                hintStyle: TextStyle(color: Colors.black38, fontSize: 15), border:
              OutlineInputBorder(borderRadius: BorderRadius.circular(10)),),style:
              TextStyle(color: Colors.black, fontWeight: FontWeight.normal, fontSize: 15),),
              )
              ],
              ),
           Padding(padding: EdgeInsets.all(15)),
           Column(
               children: [Container(
                 height: 40, width: 300, decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(10), color: Colors.white70, ),
                 child:TextField(decoration: InputDecoration(hintText: "email", border:
                 OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                     hintStyle: TextStyle(color: Colors.black38, fontSize: 15)),style:
                 TextStyle(color: Colors.black, fontWeight: FontWeight.normal, fontSize: 15, ),),
                )
               ],

              ),Padding(padding: EdgeInsets.all(15)),
           Row( children: [Padding(padding: EdgeInsets.all(50)),
             Container( height: 40, width: 120, decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                 color: Colors.white70), child:  TextField(decoration: InputDecoration(hintText: "parol",
                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),),hintStyle: TextStyle(color: Colors.black38,
                 fontSize: 15)), style: TextStyle(color: Colors.black, fontWeight: FontWeight.normal, fontSize: 15),), ),
             Padding(padding: EdgeInsets.all(30)),
             Container( height: 40, width: 120, decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                 color: Colors.white70), child:  TextField(decoration: InputDecoration(hintText: "parolni tasdiqlang",
                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),),hintStyle: TextStyle(color: Colors.black38,
                     fontSize: 15)), style: TextStyle(color: Colors.black, fontWeight: FontWeight.normal, fontSize: 15),), )
           ],
           )
            ],
          ),
        Padding(padding: EdgeInsets.all(15)),
    Column(children: [ MaterialButton(onPressed: () {}, height: 40, minWidth: 70, color: Colors.blueAccent,
      shape: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(10)), splashColor: Colors.green,
      child: Text("Davom etish", style: TextStyle(color: Colors.black87,fontSize: 15, fontWeight: FontWeight.w100),),), ],
    ),
        ]
      ),
     )
   );
  }
}

