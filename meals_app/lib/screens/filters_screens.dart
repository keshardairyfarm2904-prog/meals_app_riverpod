import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/providers/filters_provider.dart';
import 'package:meals_app/screens/tabs.dart';
import 'package:meals_app/widgets/main_drawer.dart';


class FiltersScreens extends ConsumerWidget  {
  const FiltersScreens({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilters= ref.watch(filterProvider);
    return  Scaffold(
      appBar: AppBar(
        title: Text("your filteres"),
        ),
        drawer: MainDrawer(onSelectScreen: (identifier){
          Navigator.pop(context);
          if(identifier=='meals'){
            Navigator.of(context).push(MaterialPageRoute(builder: (ctx)=> TabsScreen()));
          }
        }),
        body: 
         Column(
            children: [
              SwitchListTile(value: activeFilters[Filters.glutenFree]!, onChanged: (isChecked){
                ref.read(filterProvider.notifier).setFilter(Filters.glutenFree, isChecked);
              },
              title: Text("Gluten Free"),
              subtitle: Text("Only Include Glutene Free Milk"),
              activeColor: Colors.blueGrey,
              contentPadding: EdgeInsets.only(left: 34, right: 24),
              ),
          
             SwitchListTile(value: activeFilters[Filters.lactoseFree]!, onChanged: (isChecked){
                ref.read(filterProvider.notifier).setFilter(Filters.lactoseFree, isChecked);
              },
              title: Text("Lactose Free"),
              subtitle: Text("Only Include Lactose Free Milk"),
              activeColor: Colors.blueGrey,
              contentPadding: EdgeInsets.only(left: 34, right: 24),
              ),
          
              SwitchListTile(value: activeFilters[Filters.vegan]!, onChanged: (isChecked){
                ref.read(filterProvider.notifier).setFilter(Filters.vegan, isChecked);
              },
              title: Text("Vegan"),
              subtitle: Text("Only Include Vegan Food Products"),
              activeColor: Colors.blueGrey,
              contentPadding: EdgeInsets.only(left: 34, right: 24),
              ),
              
              SwitchListTile(value: activeFilters[Filters.vegiterian]!, onChanged: (isChecked){
                ref.read(filterProvider.notifier).setFilter(Filters.vegiterian, isChecked);
              },
              title: Text("Vegiterian"),
              subtitle: Text("Only Include Vegiterian Food Products"),
              activeColor: Colors.blueGrey,
              contentPadding: EdgeInsets.only(left: 34, right: 24),
              ),
              
            ],
          
        ),
    );
  }
}