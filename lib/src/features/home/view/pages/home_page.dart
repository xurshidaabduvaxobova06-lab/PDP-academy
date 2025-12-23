import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';


class PdpAcademy extends StatefulWidget {
  const PdpAcademy({super.key});

  @override
  State<PdpAcademy> createState() => _PdpAcademyState();
}
class _PdpAcademyState extends State<PdpAcademy> {

  @override
  void initState(){
    super.initState();
    Future.delayed(Duration(seconds: 3),()
    {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>IkkinchiOyna()));
    }
    );
  }
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
        body: Center(child:
        SvgPicture.asset("assets/logo.svg"),

        )
    );

  }
}

class IkkinchiOyna extends StatefulWidget {
  const IkkinchiOyna({super.key});

  State<IkkinchiOyna> createState() => _IkkinchiOynaState();
}

class _IkkinchiOynaState extends State<IkkinchiOyna> {

  final _formKey=GlobalKey<FormState>();
  final TextEditingController phoneNumber=TextEditingController();

  Widget build(BuildContext context) {
    var boshqaruv=Get.put(UchinchiOyna());
    return Scaffold(backgroundColor: Colors.white,
      body: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [  const SizedBox(height:90,),
          Center(child: SvgPicture.asset("assets/logo.svg")),
          SizedBox(height: 8,),
          Padding(padding: const EdgeInsets.all(55.0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Hello," , style: TextStyle(fontSize:30, fontWeight: FontWeight.bold, color: Colors.black, ),
                  ),
                  Text("You are welcome", style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w500)),
                  SizedBox(height:40,),
                  Form(key: _formKey,
                    child: Container(
                      height: 66, width: 350,
                      child: TextFormField(controller: phoneNumber, keyboardType: TextInputType.number,
                          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15,
                            color: Colors.black, ),
                          decoration:
                          InputDecoration(hintText:"+998", hintStyle: TextStyle(color: Colors.grey),
                              border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey), borderRadius: BorderRadius.circular(10)),
                              labelText: "Phone Number", labelStyle: TextStyle(color: Colors.black)),
                          onTap: (){if (phoneNumber.text.startsWith("+998")){
                            phoneNumber.text="+998";
                            phoneNumber.selection=TextSelection.fromPosition(TextPosition(offset: phoneNumber.text.length));
                          }
                          },
                          validator: (value){
                            if(value==null || value.isEmpty){
                              return "Telefon raqam kiriting";
                            }
                            if(!value.startsWith("+998")){
                              return "Telefon raqam to'liq emas";
                            }
                            String afterCode=value.substring(4);
                            if(afterCode.length!=9){
                              return "Telefon raqam to'liq emas";
                            }
                            if(!RegExp(r"^[0-9]{9}$").hasMatch(afterCode)){
                              return "Faqat raqam kiritilishi kerakk";
                            }
                            return null;
                          }
                      ),
                    ),
                  ),
                  SizedBox(height: 5,),

                  Row(
                    children: [Padding(padding: EdgeInsets.symmetric(horizontal: 25)),
                      SizedBox(width: 60, child: Divider(thickness: 1, color: Colors.grey, )),
                      Padding(padding: EdgeInsets.symmetric(horizontal: 10),child: Text("Or Sign in With",
                        style: TextStyle(color: Colors.grey, ),),),
                      SizedBox(width: 60, child: Divider(thickness: 1, color: Colors.grey,))
                    ],
                  ),
                  SizedBox(height: 15,),
                  Container(height: 58, width: 350,
                      decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(10)),

                      child: MaterialButton(onPressed: (){boshqaruv.marginZero;
                        if(_formKey.currentState!.validate()){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> TortinchiOyna()));}
                      else{ ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("telefon raqam to'liq emas"))
                      );
                      }
                      },
                        shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                        clipBehavior: Clip.antiAlias,
                        child: Text("Sign in", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600,
                            color: Colors.white),),)
                  ),
                  SizedBox(height: 30,), Center(child:
                  SvgPicture.asset("Google.svg", ), ),
                  SizedBox(height: 20,),
                  Center(
                    child: Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: [Text("Don't have on account? ", style: TextStyle(color: Colors.black),),
                        MaterialButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> UchinchiOyna()));},
                          child: Text("Sign up", style: TextStyle(color: Colors.green, fontSize: 15, fontWeight: FontWeight.w500),),)

                      ],
                    ),
                  ),

                ]
            ),
          )
        ],
      ),

    );
  }
}


class UchinchiOyna extends StatefulWidget {
  const UchinchiOyna({super.key});

  @override
  State<UchinchiOyna> createState() => _UchinchiOynaState();
}

class _UchinchiOynaState extends State<UchinchiOyna> {
  bool tekshir = false;
  final _formKey=GlobalKey<FormState>();
  final TextEditingController FirstName=TextEditingController();

  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white,
      body: Column(
        children: [SizedBox(height: 20,),
          Padding(padding: EdgeInsets.symmetric(horizontal: 40),
              child:Column(crossAxisAlignment:CrossAxisAlignment.start ,
                  children: [
                    Text("Creat an account", style: TextStyle(color: Colors.black, fontSize: 25,
                        fontWeight: FontWeight.bold),),
                    SizedBox(height: 10,),
                    Text("Let's help you set up your account,", ),
                    Text("it won't take long."),
                    SizedBox(height: 40,),
                    Container(height: 66, width: 350, child: Form(key: _formKey,
                      child: Container(
                        height: 66, width: 350,
                        child: TextFormField(controller: FirstName, keyboardType: TextInputType.number,
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15,
                              color: Colors.black, ),
                            decoration:
                            InputDecoration(hintText:"Enter First Name", hintStyle: TextStyle(color: Colors.grey),
                                border: OutlineInputBorder(
                                    borderSide: BorderSide(color: Colors.grey), borderRadius: BorderRadius.circular(10)),
                                labelText: "First Name", labelStyle: TextStyle(color: Colors.black)),

                            validator: (value){
                              if(value==null || value.isEmpty){
                                return "Ismingizni kiriting";
                              }
                              return null;
                            }
                        ),
                      ),
                    ),
                    ),
                    SizedBox(height: 25,),
                    Container(height: 66, width: 350, child: TextField(style: TextStyle(color: Colors.black),
                      decoration: InputDecoration(hintText: "Enter Last Name", hintStyle: TextStyle(color: Colors.grey),
                          labelText: "Last Name" , labelStyle: TextStyle(color: Colors.black),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.grey))),),),
                    SizedBox(height: 25,),
                    Container(height: 70, width: 350, child: TextField(
                      style: TextStyle(color: Colors.black),
                      decoration: InputDecoration(hintText: "+998", hintStyle: TextStyle(color: Colors.grey),
                          labelText: "Phone Number" , labelStyle: TextStyle(color: Colors.black, ),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.grey))),),),
                    Row(children: [Checkbox(value: tekshir, onChanged: (bool? qiymat){
                      setState(() {
                        tekshir=qiymat!;
                      });
                    },
                      activeColor: Colors.green,
                    ),
                      Flexible(child: Text("Assept terms & Condition", style: TextStyle(color: Colors.grey),))
                    ],
                    ),
                    SizedBox(height: 30,),
                    Container(height: 58, width: 350,
                        decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(10)),

                        child: MaterialButton(onPressed: (){if(_formKey.currentState!.validate()){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> TortinchiOyna()));}
                        else{ ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Ismingizni kiriting"))
                        );
                        }
                        },shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                          clipBehavior: Clip.antiAlias,
                          child: Text("Sign in", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600,
                              color: Colors.white),),)
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [Padding(padding: EdgeInsets.symmetric(horizontal: 25)),
                        SizedBox(width: 60, child: Divider(thickness: 1, color: Colors.grey, )),
                        Padding(padding: EdgeInsets.symmetric(horizontal: 10),child: Text("Or Sign in With",
                          style: TextStyle(color: Colors.grey, ),),),
                        SizedBox(width: 60, child: Divider(thickness: 1, color: Colors.grey,)),
                      ],
                    ),
                  ]
              )
          ),
          SizedBox(height: 20,),
          Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
                children: [Center(
                  child: SvgPicture.asset("Google.svg", ), ),

                  SizedBox(height: 15,),
                  Center(
                      child: Row(mainAxisAlignment: MainAxisAlignment.center,
                          children:[Text("Don't have on account? ", style: TextStyle(color: Colors.black),),
                            MaterialButton(onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> TortinchiOyna()));
                            }, child: Text("Sign in", style: TextStyle(color: Colors.green, fontSize: 15, fontWeight: FontWeight.w500),),),
                          ]
                      )
                  )
                ]
            ),
          ),
        ],
      ),
    );
  }
}
class TortinchiOyna extends StatefulWidget {
  const TortinchiOyna({super.key});

  @override
  State<TortinchiOyna> createState() => _TortinchiOynaState();
}

class _TortinchiOynaState extends State<TortinchiOyna> {
  @override

  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [  const SizedBox(height:90,),
              Center(child: SvgPicture.asset("assets/logo.svg")),
              SizedBox(height:50,),
              Row(
                  children: [
                    Padding(padding: EdgeInsets.symmetric(horizontal: 55)),
                    Container(height: 70, width: 50, decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), ),
                        child: TextField(style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w500),
                          decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.grey)),
                          ),
                        )
                    ),Padding(padding: EdgeInsets.symmetric(horizontal: 15)),
                    Container(height: 70, width: 50, decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), ),
                        child: TextField(style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w500),
                          decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.grey)),
                          ),
                        )
                    ),Padding(padding: EdgeInsets.symmetric(horizontal: 15)),
                    Container(height: 70, width: 50, decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), ),
                        child: TextField(style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w500),
                          decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.grey)),
                          ),
                        )
                    ),Padding(padding: EdgeInsets.symmetric(horizontal: 15)),

                    Container(height: 70, width: 50, decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20), ),
                        child: TextField(style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w500),
                          decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.grey)),
                          ),
                        )
                    ),
                  ]
              ),SizedBox(height: 20,),
              Center(child: Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [Text("Sent again after", style: TextStyle(fontWeight: FontWeight.w700),),
                  Text("  (59 seconds)", style: TextStyle(color: Colors.green, fontWeight: FontWeight.w700), )],))
            ]
        )
    );
  }
}
class YangiOyna extends StatefulWidget {
  const YangiOyna({super.key});

  @override
  State<YangiOyna> createState() => _YangiOynaState();
}

class _YangiOynaState extends State<YangiOyna> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

    );
  }
}



