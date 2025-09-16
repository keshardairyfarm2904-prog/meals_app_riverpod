import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/providers/meals_provider.dart';
import 'package:meals_app/screens/filters_screens.dart';


enum Filters{
  glutenFree,
  lactoseFree,
  vegan,
  vegiterian
}


class FilterNotifier extends StateNotifier<Map<Filters, bool>>{
  FilterNotifier(): super({
    Filters.glutenFree : false,
    Filters.lactoseFree: false,
    Filters.vegan : false,
    Filters.vegiterian : false
  });

  void setFilters(Map<Filters, bool> chosenFilters){
    state = chosenFilters;
  }

  void setFilter(Filters filter, bool isActive){
    state = {
      ...state,
      filter: isActive
    };
  }


}

final filterProvider = StateNotifierProvider<FilterNotifier, Map<Filters, bool>>((ref){
  return FilterNotifier();
});


final filteredMealsProvider = Provider((ref){
  final meals = ref.watch(mealsProivder);
  final activeFilters = ref.watch(filterProvider);

  return meals.where((meals){
    if(activeFilters[Filters.glutenFree]! && !meals.isGlutenFree){
      return false;
    }

    if(activeFilters[Filters.lactoseFree]! && !meals.isLactoseFree){
      return false;
    }

    if(activeFilters[Filters.vegan]! && !meals.isVegan){
      return false;
    }

    if(activeFilters[Filters.vegiterian]! && !meals.isVegeterian){
      return false;
    }
    return true;
  }).toList();
});

