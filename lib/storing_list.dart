import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StoringList extends StatefulWidget{
  @override
  State<StoringList> createState() => _StoringListState();
}

class _StoringListState extends State<StoringList> {
List<String>itemList=[];

void initState(){
  super.initState();
  loadItems();
}

void addItem(String item){
  setState(() {
    itemList.add(item);
  });
}

void loadItems()async{
  SharedPreferences prefs=await SharedPreferences.getInstance();
  setState(() {
    itemList=prefs.getStringList('items')??[];
  });
}

void saveUtems(List<String>items)async{
  SharedPreferences prefs=await SharedPreferences.getInstance();
  setState(() {
    prefs.setStringList('items',items);
  });
}


  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title: Text("Shared Preference List"),backgroundColor: Colors.blue,
    ),
     body: Padding(
       padding: const EdgeInsets.all(8.0),
       child: Column(
        children: [
    
          TextField(onSubmitted: (Value){
            addItem(Value);
          },   decoration: InputDecoration(border: OutlineInputBorder(),hintText: "Enter an item")
          ),
          Expanded(child: 
          ListView.builder(
            itemCount: itemList.length,
            itemBuilder:(context,index){
              return ListTile(
                title: Text(itemList[index]),
              );
            } 
          ))
        ],
       ),
     ),
    );
  }
}