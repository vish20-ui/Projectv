import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {

  String display = "Type the text";
  List<String> txt = [];
  TextEditingController textwrite = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
       appBar: AppBar(
       toolbarHeight: 60,
        backgroundColor: Colors.amber,
        title: Text("To-Do App",style: TextStyle(fontWeight: FontWeight.bold),),
),
body: Column(
             
children: [
         


        Row(

         children: [
          Expanded(child: 


          Container(

        padding: EdgeInsets.all(20),
        child: TextField(
          controller: textwrite,
          decoration: InputDecoration(
        border: OutlineInputBorder(), labelText: "Enter your Task...."
        ),),
      ),
          ),

        Container(
          padding: EdgeInsets.all(10),
          child:  MaterialButton(
        color: Colors.black,
        height: 55,
        shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        
        child: Text("Add",style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold ),),
        onPressed: () {
            setState(() {
              txt.add(textwrite.text);
              textwrite.clear();
              
            });
        }
      ), 
        )
    
         ],

        ),


          Flexible(
            child: ListView.builder(
              itemCount: txt.length,
            itemBuilder: (context,index){
              return Row(
                children: [
            
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(20),
                    child:Text(txt[index]) ,
                  ),
                ),
            
            
                    MaterialButton(
            child : Icon( Icons.delete ),
            onPressed: () {
              setState(() {
                
                txt.removeAt(index);
              });
            }
            
            
                    ),
            
                   
            
            
                ],
              );
            
              
            
            
            
            
            }),
          )
],
),
      ),
    );
  }
}
