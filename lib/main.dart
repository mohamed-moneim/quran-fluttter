import 'dart:async';
import 'package:flutter/material.dart';
import 'package:infinite_carousel/infinite_carousel.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const appTitle = 'القرآن الكريم تلاوة و حفظ';

  @override
  Widget build(BuildContext context) {


    return const MaterialApp(
    home: MyHomePage(title: appTitle)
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
  late InfiniteScrollController _controller;
  List<String> juz2 =[];
  List<Map> surah= [];
  List<String> page = [];

  Future<dynamic> loadJsonAsset() async {
    var jsonString = await   rootBundle.loadString("mushaf/SUR.json");
    final data = jsonDecode(jsonString);
    return data;
  }
  Future<void> readsura() async{
    await loadJsonAsset().then((data) {
      for(var i=0;i<data["items"].length;i++){
        setState(() {
          surah.add(data['items'][i]);

        });
      }
    });
  }

  @override
   void initState()  {
    super.initState();
    _controller = InfiniteScrollController(initialItem: 0);
    for(var i = 1;i<=30;i++){
      juz2.add(i.toString());
    }
    readsura();

  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();


  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();

  }
  @override
  Widget build(BuildContext context) {
    return
      Directionality(
        textDirection: TextDirection.rtl,
      child:
       Scaffold(
      appBar:  AppBar(title: Text(widget.title),
        backgroundColor: const  Color(0xff697b7f)),

      body:
        InfiniteCarousel.builder(  itemCount: 624,

        itemExtent:470,
        center: true,
        anchor: 0.0,
        velocityFactor: 0.2,
        onIndexChanged: (index) {},
        controller: _controller,
        axisDirection: Axis.horizontal,
        loop: true,
  itemBuilder: (context, itemIndex, realIndex) {
        return Image(
      image : AssetImage('mushaf/standard2-quran_${itemIndex+1}.jpg')
        );
  },
),
      drawer: Drawer(
        backgroundColor: const Color(0xff697b7f),
        // Add a ListView to the drawer. This ensures the user can scroll
        // through the options in the drawer if there isn't enough vertical
        // space to fit everything.
        child: ListView(
          // Important: Remove any padding from the ListView.
          children: [
            const Image(image: AssetImage('mushaf/QuranKareem.png')),
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(

              children: [
                const Center(
                  child:
              ListTile(
                title: Center(
                  child:
                  Text('ذهاب إلي الصفحة',style: TextStyle(color: Colors.white,fontSize: 20))),
              ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: 'اختر رقم الصفحة',
                    hintStyle: TextStyle(fontSize: 20.0, color: Color(0xffd1d8da)),
                ),onChanged: (text) {
                _controller.jumpToItem(int.parse(text)+2);
              },
              ),
              const ListTile(
                title:  Center(
    child:                   Text('ذهاب إلي الجزء',style: TextStyle(color: Colors.white,fontSize: 20))),

              ),
              DropdownButton<String>(
                isExpanded: true,

                items: juz2.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (val) {
                  var juz2 = int.parse(val!);
                  if(int.parse(val)==1){
                    _controller.jumpToItem(3);

                  }else{
                    _controller.jumpToItem(juz2*20+4-20);

                  }


                },
              ),
              const Center(
                child:
                ListTile(
                  title:   Center(
                      child:                   Text('ذهاب إلي السورة',style: TextStyle(color: Colors.white,fontSize: 20))),

                ),
              ),
          DropdownButton<String>(
              isExpanded: true,

              items: surah.map((Map map) {
                return  DropdownMenuItem<String>(
                  value: map["title"],
                  child:  Text(
                    map["title"]+" "+map["titleAr"],
                  ),
                );
              }).toList(),
              onChanged: (val) {

                Iterable<Map<dynamic,dynamic>> s = surah.where((element) => element['title']== val);
                _controller.jumpToItem(int.parse(s.first["pages"])+2);
              }
          ),
          ],
          ),),],
    ),      ),
      ),
    );
  }
}