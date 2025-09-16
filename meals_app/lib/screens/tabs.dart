import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/categories.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/providers/favorites_providers.dart';
import 'package:meals_app/providers/filters_provider.dart';
import 'package:meals_app/providers/meals_provider.dart';
import 'package:meals_app/screens/filters_screens.dart';
import 'package:meals_app/screens/meals.dart';
import 'package:meals_app/widgets/main_drawer.dart';

const kInitialFilters = {
  Filters.glutenFree: false,
  Filters.lactoseFree: false,
  Filters.vegiterian: false,
  Filters.vegan: false
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});


  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {

  int _selectedPageIndex = 0;
  var activePageTitle = 'Categories';

void selectPage(int index){
    setState(() {
      _selectedPageIndex = index;
      // activePageTitle = 'Favorites';
    });
}

void _setScreen(String identifier) async{
   Navigator.pop(context);
  if(identifier=='filters'){
  await Navigator.of(context).push<Map<Filters, bool>>(
      MaterialPageRoute(builder: (ctx)=> FiltersScreens())
    );
    // Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (ctx)=>FiltersScreens()));
  }else{
    Navigator.pop(context);
  }
}
  @override
  Widget build(BuildContext context) {
    // final meals = ref.watch(mealsProivder);
    // final activeFilters = ref.watch(filterProvider);
    final availableMeals = ref.watch(filteredMealsProvider);


    Widget activePage =  CategoriesScreen(availableMeals: availableMeals,);

    if(_selectedPageIndex == 1){
      print("running fav");
      final favoriteMeals = ref.watch(favoriteMealsProvider);
      activePage = MealsScreen( meals: favoriteMeals);
      activePageTitle = "Your Favorites";
    }
    else{
      print("running cat");
      activePage = CategoriesScreen(availableMeals: availableMeals,);
      activePageTitle = "Categories";
    }
    return  Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
      ),
      drawer: MainDrawer(onSelectScreen:  _setScreen,),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){selectPage(index);},
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.set_meal), label: "Categories"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Favorites"),

        ],
      ),
    );
  }
}