import 'dart:developer';
import 'package:flutter/material.dart';




class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController birinchiMaydon = TextEditingController();
  TextEditingController ikkinchiMaydon = TextEditingController();
  bool open = false;
  bool isLloading = false;

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:SingleChildScrollView(
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            Icon(Icons.account_circle, size: 100, color: Colors.blue,),
            SizedBox(height: 10,), Text("Xush kelibsiz", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
            SizedBox(height: 10,),
            Text("Tizimga kirish uchun ma'lumotlaringizni kiriting", style: TextStyle(
              color: Colors.grey), textAlign: TextAlign.center,),
            SizedBox(height: 30,),
            TextField(controller: birinchiMaydon,
            decoration: InputDecoration(hintText: "Email",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
            suffixIcon: Icon(Icons.email_outlined)),
            ),
            SizedBox(height: 30,),
            TextField(obscureText: open, 
            controller: ikkinchiMaydon, decoration: InputDecoration(suffixIcon: IconButton(
                  icon: open==false ? Icon(Icons.visibility) : Icon(Icons.visibility_off),  
                  onPressed: () {
                    setState(() {
                      open=!open;
                      log(open.toString());
                    });
                  }),
                hintText: "Parol", border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))
              ),),
            SizedBox(height: 40,),
            MaterialButton(height: 50, minWidth: 200, color:Colors.blueAccent, shape:OutlineInputBorder(borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none) ,
                splashColor: Colors.green,
                onPressed:(){ Navigator.push(context, MaterialPageRoute(builder: (context)=>App()));
                },
              child: Text("Kirish", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 25, color: Colors.white,
              ), ),
            
            ),
            SizedBox(height: 5,),
            TextButton(onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context)=>RegistrationPage()));},
      child: Text("Ro'yxatdan o'tmaganmisiz?")),
          ],
        ),
        ),
      ),
      )
    );
  }
}

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  TextEditingController birinchiOyna=TextEditingController();
  TextEditingController ikkinchiOyna=TextEditingController();
  TextEditingController fullName=TextEditingController();
  bool open=false;
  bool isLoading=false;

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(controller:fullName , decoration: InputDecoration(hintText: "Full name",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  prefixIcon: Icon(Icons.person)),),
              SizedBox(height: 30,),
              TextField(controller: birinchiOyna, decoration: InputDecoration(hintText: "Email",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  prefixIcon: Icon(Icons.email)),
                keyboardType: TextInputType.emailAddress,),
              SizedBox(height: 30,),
              TextField(obscureText: open,
                controller: ikkinchiOyna, decoration: InputDecoration(suffixIcon: IconButton(
                  icon: open==false ? Icon(Icons.visibility) : Icon(Icons.visibility_off),
                  onPressed: (){
                    setState(() {
                      open=!open;
                      log(open.toString());
                    });
                  }, ),
                    hintText: "Parol",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    prefixIcon: Icon(Icons.lock)),
              ),
              SizedBox(height: 30,),
              MaterialButton(height: 50, minWidth: 200, color: Colors.black, shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),borderSide: BorderSide.none
              ),
                onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (context)=>App()));},

                child: Text("Registration", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20,color: Colors.white),),),
              SizedBox(height: 5,),
              TextButton(onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage()));
              }, child: Text("Akkauntingiz bormi?"))
            ],
          ),),
      ),
    );
  }
}



class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Asosiy oyna", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25,  ),),
      ),
    );
  }
}

// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:testing_lottie/first_page.dart';
// import 'package:testing_lottie/lesson_1.dart';
// import 'package:testing_lottie/login_page.dart';
// import 'package:test`ing_lottie/registration_page.dart';
//
// import 'firebase_options.dart';
//
// void main() async{
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//   runApp(MaterialApp(debugShowCheckedModeBanner: false,
//       home: LoginPage()));
// }
