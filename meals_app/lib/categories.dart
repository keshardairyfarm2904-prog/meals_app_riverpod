import 'package:flutter/material.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/models/Category.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/meals.dart';
import 'package:meals_app/widgets/category_grid_item.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key, required this.availableMeals});
 
  final List<Meal> availableMeals;
  void _selectCategory(BuildContext context, Category category,) {
   final filteredMeals = dummyMeals.where((element)=> element.categories.contains(category.id)).toList();
   print("category tapped was ${category.id}");
    print("filtered meals is ${filteredMeals}");
    print("dummy meals is ${dummyMeals.length}");

    Navigator.of(context).push(MaterialPageRoute(builder: (ctx)=>MealsScreen(title: category.title, meals: filteredMeals)));
  }
  @override
  Widget build(BuildContext context) {
    return GridView(
    // return  Scaffold(
    //   appBar: AppBar(
    //     title:  Text("pick your category"),
    //     ),
    //   body: GridView(
        padding: EdgeInsets.all(22),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20
          ),
        children: [
          for(final category in availableCategories)
            CategoryGridItem(category: category, onSelectCategory: (){_selectCategory(context, category);},)
        ],
          
          );
          
    // );
  }
}