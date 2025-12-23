import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  TextEditingController email=TextEditingController();
  TextEditingController parol=TextEditingController();
  TextEditingController toliqIsmVaFamilya=TextEditingController();
  bool ochiqmi = false;
  bool isLoading=false;
  void royxatdanOtish() async{
    setState(() {
      isLoading=true;
    });
    final SharedPreferences data = await SharedPreferences.getInstance();
    await data.setBool("royxatdanOtganmi", true);
    setState(() {
      isLoading=false;
    });
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>ProfilePage()));
  }
  Widget build(BuildContext context) {
    return Scaffold(
    body: Center(
      child: Padding(padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(mainAxisAlignment: MainAxisAlignment.center,
      children: [TextField(controller: toliqIsmVaFamilya, decoration: InputDecoration(
        hintText: "To'liq ism",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
      ),
      ),
      SizedBox(height:30 ,),
        TextField(controller: email, decoration: InputDecoration(hintText: "Email",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),),
        SizedBox(height: 30,),
        TextField(obscureText: ochiqmi, controller: parol, decoration: InputDecoration(suffixIcon: IconButton(
            icon: ochiqmi==false ? Icon(Icons.visibility ) : Icon(Icons.visibility_off),
            onPressed: (){
              setState(() {
                ochiqmi =! ochiqmi;
                log(ochiqmi.toString());
              });
            }, ),
          hintText: "Parol", border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
        ),
        ),
        SizedBox(height: 50,),
        MaterialButton(height: 70, minWidth: 200, color: Colors.black, shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20)
        ),
            onPressed:  (){
          royxatdanOtish();
            },
          child: isLoading ? Center(child: CircularProgressIndicator(),): Text("Registration",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 25,color: Colors.white),),
        ),
        SizedBox(height: 10,),
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text("Akkauntingiz bormi  "))
      ],),),
    ),
    );
  }
}
//   bool otganmi=false;
//   @override
//   void initState(){
//   super.initState();
//   tekshir();
//   }
//   tekshir() async{
//   final SharedPreferences prefs= await SharedPreferences.getInstance();
//   otganmi=prefs.getBool("royhatdanotganmi") ?? false;
//
//   }
//   Widget build(BuildContext context) {
//   return MaterialApp(
//
//   debugShowCheckedModeBanner: false,
//   home: otganmi ? ProfilePage() : RegisterPage(),
//   );
//   }


class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfiPageState();
}

class _ProfiPageState extends State<ProfilePage> {
  @override
  bool isLoading=false;
  String ismVaFamilya="";
  String email="";
  String parol="";
  void initState(){
    olibKel();
    super.initState();
  }
  void olibKel() async {
    setState(() {
      isLoading=true;
    });
    final data = await SharedPreferences.getInstance();
    ismVaFamilya=await data.getString("ismVaFamilya") ?? "" ;
    email = await data.getString("email") ?? "";
    parol = await data.getString("parol") ?? "";
    setState(() {
      isLoading = false;
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile"),),
      body: Center(
        child: isLoading ? CircularProgressIndicator() : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text(ismVaFamilya, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 25),),
            SizedBox( height: 20,),
            Text(parol,style: TextStyle(fontWeight: FontWeight.w800, fontSize: 25),)
          ],
        ),
      ),

    );
  }
}

