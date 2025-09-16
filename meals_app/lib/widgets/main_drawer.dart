import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key, required this.onSelectScreen});

  final void Function(String screenName) onSelectScreen;
  @override
  Widget build(BuildContext context) {
    return  Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 230, 280, 220),
                  Color.fromARGB(230, 238, 18, 18),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight
              ),
            ),
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.fastfood, size: 48, color: Colors.cyan),
                SizedBox(width: 18,),
                Text("Cooking", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 49, color: Colors.white),)
              ],
              )
              ),
              ListTile(
                leading: Icon(Icons.restaurant, ),
                title: Text("Meals",),
                onTap: (){onSelectScreen("meals");}
              ),
               ListTile(
                leading: Icon(Icons.filter, ),
                title: Text("Filters",),
                onTap: (){onSelectScreen("filters");} ,
              ),
              
        ],
      )


    );
  }
}