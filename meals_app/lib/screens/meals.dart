import 'package:flutter/material.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/meal_details.dart';
import 'package:meals_app/widgets/meal_item.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key,  this.title, required this.meals});

  final String? title;
  final List<Meal> meals;


  void selectMeal(BuildContext context, Meal meal){
    Navigator.of(context).push(MaterialPageRoute(builder: (ctx)=>MealDetailsScreen(meal: meal, )));
  }

  @override
  Widget build(BuildContext context) {

    Widget content =  ListView.builder(
      itemCount: meals.length,
      itemBuilder: (ctx, index)=> MealItem( meal: meals[index], onSelectMeal: selectMeal,));

    if(meals.isEmpty){
      print("meal length is ${meals.length}");
      content = Center(
        child: Column(mainAxisSize: MainAxisSize.max, children: [
          Text("no meals found!",style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            color: Theme.of(context).colorScheme.onBackground,
          ),
          ),
          SizedBox(height: 16,),
          // Text("try selecting different category", style: Theme.of(context).colorScheme.onBackground,),
        ],),
      );
    }

    if(meals.isNotEmpty){
      content = ListView.builder(itemCount: meals.length  , itemBuilder: (ctx, index)=> MealItem(meal: meals[index], onSelectMeal: selectMeal,));
    }

    if(title==null  ){
      return content;
    }

    return  Scaffold(
      appBar: AppBar(
        title: Text(title!),

      ),

      body:content,
    );
  }
}