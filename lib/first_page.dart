import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
//import 'package:testing_lottie/second_page.dart';
import 'package:flutter/material.dart';

class Uzum extends StatefulWidget {
  const Uzum({super.key});

  @override
  State<Uzum> createState() => _UzumState();
}

class _UzumState extends State<Uzum> {

List<String> reklamalar=["https://habrastorage.org/getpro/habr/upload_files/fe9/f77/5db/fe9f775dbd1d27bf7c2d1a92835e6a08.png",
  "https://tse3.mm.bing.net/th/id/OIP.yqzNQ147jjmjnMnhQmxUBAHaD4?rs=1&pid=ImgDetMain&o=7&rm=3.jpg",
  "https://i.ytimg.com/vi/EbSjsbRxm0A/maxresdefault.jpg",
  "https://img4.teletype.in/files/f6/3b/f63b7e0b-ad0c-4bdd-a531-c0b4b098f45a.png",
  "https://www.gazeta.uz/media/img/2023/05/7VIzEp16847593932600_l.jpg",
  "https://mayak-bel.by/upload/iblock/5c4/clfbur629kuyd1xcd73vxa5rr9lsdzrc.jpg",
  "https://marketopt.info/wp-content/uploads/2024/11/img_3919.jpg",
  " https://proactions.ru/media/billboard/20250311-0503_2iJrlGT.jpg",
  "https://images.uzum.uz/d3287pb4eu2up0au55ng/original.jpg",
];
List<String> foydalanish=["https://images.uzum.uz/d3dvo85r1spn6sl2hhv0/original.jpg",
  "https://images.uzum.uz/d3tira6j76ol453cc0fg/original.jpg",
  "https://images.uzum.uz/d1c4fhb3uvppu2ad1ga0/original.jpg",
  "https://images.uzum.uz/cntid6tlqsilsr3k5tqg/original.jpg",
  "https://images.uzum.uz/d32roa7iub35i07l37q0/original.jpg",
  "https://images.uzum.uz/d01liq47fd1p445tdai0/original.jpg",
  "https://images.uzum.uz/d3v1ia5sp2tj49o6ua90/original.jpg",
  "https://images.uzum.uz/cuq9o1rvgbkm5ehfjcj0/t_product_540_high.jpg",
  "https://images.uzum.uz/d26q5r52lln1ps3cfue0/original.jpg",
  "https://images.uzum.uz/d1ckdli7s4fup34b9g50/original.jpg"
];
List<String> Tavsiyalar=["https://habrastorage.org/getpro/habr/upload_files/fe9/f77/5db/fe9f775dbd1d27bf7c2d1a92835e6a08.png",
  "https://tse3.mm.bing.net/th/id/OIP.yqzNQ147jjmjnMnhQmxUBAHaD4?rs=1&pid=ImgDetMain&o=7&rm=3.jpg",
  "https://i.ytimg.com/vi/EbSjsbRxm0A/maxresdefault.jpg",
  "https://img4.teletype.in/files/f6/3b/f63b7e0b-ad0c-4bdd-a531-c0b4b098f45a.png",
  "https://www.gazeta.uz/media/img/2023/05/7VIzEp16847593932600_l.jpg",
  "https://mayak-bel.by/upload/iblock/5c4/clfbur629kuyd1xcd73vxa5rr9lsdzrc.jpg",
  "https://marketopt.info/wp-content/uploads/2024/11/img_3919.jpeg",
  "https://proactions.ru/media/billboard/20250311-0503_2iJrlGT.jpg",
  "https://images.uzum.uz/d3287pb4eu2up0au55ng/original.jpg",
];
List<String> Tovarlar=["https://images.uzum.uz/d3dvo85r1spn6sl2hhv0/original.jpg",
  "https://images.uzum.uz/d3tira6j76ol453cc0fg/original.jpg",
  "https://images.uzum.uz/d1c4fhb3uvppu2ad1ga0/original.jpg",
  "https://images.uzum.uz/cntid6tlqsilsr3k5tqg/original.jpg",
  "https://images.uzum.uz/d32roa7iub35i07l37q0/original.jpg",
  "https://images.uzum.uz/d01liq47fd1p445tdai0/original.jpg",
  "https://images.uzum.uz/d3v1ia5sp2tj49o6ua90/original.jpg",
  "https://images.uzum.uz/cuq9o1rvgbkm5ehfjcj0/t_product_540_high.jpg",
  "https://images.uzum.uz/d26q5r52lln1ps3cfue0/original.jpg",
  "https://images.uzum.uz/d1ckdli7s4fup34b9g50/original.jpg"
];
List<String> nomlar=[

];
TextEditingController controller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: Column(
        children: [Container(margin: EdgeInsets.all(10),
          padding: EdgeInsets.symmetric(horizontal: 10),
          height: 40, width: double.infinity,  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black38)),
          child: Row(
            children: [Icon(Icons.search, color: Colors.black38,),
              SizedBox(width: 5,),
              Expanded(child:TextField(decoration: InputDecoration(hintText: "Maxsulot va toifalarni qidirish",
          hintStyle: TextStyle(color: Colors.black38, fontWeight: FontWeight.normal, fontSize: 15, ),
                border: InputBorder.none
          )
      ),
              ),
        ]
          )
    ), Container(margin: EdgeInsets.symmetric(horizontal: 10),
      padding: EdgeInsets.all(10),
          decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.blue, Colors.purple ],),
            borderRadius: BorderRadius.circular(10),),
          child: Row(
            children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text("Muddatli to'lovga xaridlarga 25 mln", style: TextStyle(color: Colors.white,
              fontSize:15, fontWeight: FontWeight.bold ),
                  ),
                SizedBox(height: 3,),
                Text("Hoziroq olish mimkin", style: TextStyle(color: Colors.white70, fontSize: 12),),

              ],
            )
            ),
            Icon(Icons.arrow_forward, color: Colors.white,),
            ]
          )
        ),
          Padding(padding: EdgeInsets.all(10)),
          SizedBox(
            height: 100,
             child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 10),
              itemCount: reklamalar.length,
              itemBuilder: (context, index) {
                return Container(
                  width: 250,
                  margin: EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(color: Colors.grey,
                    image: DecorationImage(image: NetworkImage(reklamalar[index % reklamalar.length]),
                    fit: BoxFit.cover),
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              },
            ),
          ),
              Padding(padding: EdgeInsets.symmetric(horizontal: 15)),
              Center(child: GridView.builder(shrinkWrap: true, itemCount: 10,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5,
                 crossAxisSpacing: 10, mainAxisSpacing: 10),
                  itemBuilder: (context, index){
                    return Container(width: 20,height: 20,
                      padding: EdgeInsets.all(25),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(color: Colors.grey,image: DecorationImage(
                          image: NetworkImage(foydalanish[index]),
                          fit: BoxFit.cover),
                          borderRadius: BorderRadius.circular(10),),
                    );
                  }),),
      Center(child:Container(
          margin: EdgeInsets.all(10),
          height: 250, width: double.infinity, decoration: BoxDecoration(color: Colors.black,
          borderRadius: BorderRadius.circular(15)),
           child: ListView.builder(scrollDirection:Axis.horizontal,
            itemCount: Tavsiyalar.length,
            padding: EdgeInsets.symmetric(horizontal: 5),
            itemBuilder: (context, index ){
                    return Container(padding:EdgeInsets.all(10),
            margin: EdgeInsets.all(10),
            height: 150, width: 150,
                    decoration: BoxDecoration( color: Colors.grey, borderRadius: BorderRadius.circular(10)),);
            }
            ),
      ),
      ),
              SizedBox(height: 70, child: ListTile(trailing: Text("Hammasi", ),)),
              Padding(padding: EdgeInsets.all(8)),
              Center( child: GridView.builder(shrinkWrap: true, itemCount: Tovarlar.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,mainAxisSpacing: 2, crossAxisSpacing: 1
              ), itemBuilder: (context, index) {
                    return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Yangioyna(ism: "cotroller.text",
                              rasm:"https://images.uzum.uz/d3tira6j76ol453cc0fg/original.jpg", tavsif: 'Ayollar uchun ', narx: '250000',),
                            ),
                          );
                        },child: Container(margin: EdgeInsets.all(10),
                  height: 180, width: 150, decoration: BoxDecoration(color: Colors.grey,
                borderRadius: BorderRadius.circular(10)),
                    )
                    );
                  }
                  ),

            ) ,
        ]
    )
      ),
          bottomNavigationBar: BottomNavigationBar(items: [BottomNavigationBarItem(icon: Icon(Icons.border_color),
         label: "Ma'lumot uchun"), BottomNavigationBarItem(icon: Icon(Icons.home), label: "yetkazib berish"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Sevimlilar"), ],
          ),

    );

  }

}


class Yangioyna extends StatefulWidget {
  const Yangioyna({super.key, required this.ism, required this.rasm, required this.tavsif,
    required this.narx});
  final String ism;
  final String rasm;
  final String tavsif;
  final String narx;
  @override
  State<Yangioyna> createState() => _YangioynaState();
}

class _YangioynaState extends State<Yangioyna> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            Text(widget.tavsif),
            SizedBox(height: 10,),
            Container(height: 150, width: 250, decoration: BoxDecoration(color:Colors.grey,
                image: DecorationImage(image: NetworkImage("https://images.uzum.uz/d3tira6j76ol453cc0fg/original.jpg"),
                fit: BoxFit.cover), borderRadius: BorderRadius.circular(10)
            ),

            ),
            SizedBox( height: 50,
              child: TextField( style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15,
                  color: Colors.black),),),
          ],
        ),
      ),
    );
  }
}

