import 'package:flutter/material.dart';

class PhoneNumber extends StatelessWidget {
  PhoneNumber({super.key}) {
  }
  final _formKey=GlobalKey<FormState>();
  final TextEditingController phoneNumber=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return    Form(key: _formKey,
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
            onTap: (){if (!phoneNumber.text.startsWith("+998")){
              phoneNumber.text="+998";
              phoneNumber.selection=TextSelection.fromPosition(TextPosition(offset: phoneNumber.text.length));
            }
            },
            validator: (value){
              if(value==null || value.isEmpty){return "Telefon raqam kiriting";
              }
              if(!value.startsWith("+998")){return "Telefon raqam to'liq emas";
              }
              String afterCode=value.substring(4);
              if(afterCode.length!=9){return "Telefon raqam to'liq emas";
              }
              if(!RegExp(r"^[0-9]{9}$").hasMatch(afterCode)){return "Faqat raqam kiritilishi kk";
              }
              return null;
            }
        ),
      ),
    );
  }
}
