import 'package:flutter/material.dart';
import 'package:meals_app/models/Category.dart';
import 'package:meals_app/models/meal.dart';

const availableCategories = [
  
  Category(id:  'c1', title: 'Italin', color: Colors.purple),
  Category(id:  'c2', title: 'Quick & Easy', color: Colors.amber),
  
  Category(id:  'c3', title: 'Hamburgers', color: Colors.red),
  
  Category(id:  'c4', title: 'German', color: Colors.blue),

  Category(id:  'c5', title: 'Light & Lovely', color: Colors.green),
  
  Category(id:  'c6', title: 'Breakfast', color: Colors.lightBlue),
  
  Category(id:  'c7', title: 'Asian', color : Colors.lightGreen),
    
  Category(id:  'c8', title: 'Light & Lovely', color: Colors.green),
  
  Category(id:  'c9', title: 'Breakfast', color: Colors.lightBlue),
  
  Category(id:  'c10', title: 'Asian', color : Colors.lightGreen),
  
];


const dummyMeals = [
  Meal(
    id: 'm1', 
    categories: ['c1'], 
    title: 'Noodles', 
    affordability: Affordability.affordable, 
    complexity: Complexity.challenging, 
    imageUrl: 'https://www.allrecipes.com/thmb/ZhDrBmciWzegNpBWB-5LXEvULao=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Easyspaghettiwithtomatosauce_11715_DDMFS_4x3_2424-8d7bf30b2622465f9dd78a2c6277eeb8.jpg',
    duration: '20 minutes',
    ingredient: [
      '4 Tomatoes',
      '1 tablespoon olive oil',
      '1 onion'
    ],
    steps: [
      'step1',
      'step2'
    ],
    isGlutenFree: false,
    isLactoseFree: false,
    isVegan: true,
    isVegeterian: true),


      Meal(
    id: 'm2', 
    categories: ['c2'], 
    title: 'Potatoes Chips', 
    affordability: Affordability.affordable, 
    complexity: Complexity.challenging, 
    imageUrl: 'https://www.allrecipes.com/thmb/ZhDrBmciWzegNpBWB-5LXEvULao=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Easyspaghettiwithtomatosauce_11715_DDMFS_4x3_2424-8d7bf30b2622465f9dd78a2c6277eeb8.jpg',
    duration: '20 minutes',
    ingredient: [
      '4 Tomatoes',
      '1 tablespoon olive oil',
      '1 onion'
    ],
    steps: [
      'step1',
      'step2'
    ],
    isGlutenFree: true,
    isLactoseFree: false,
    isVegan: true,
    isVegeterian: true),

      Meal(
    id: 'm3', 
    categories: ['c3'], 
    title: 'Pasta', 
    affordability: Affordability.affordable, 
    complexity: Complexity.challenging, 
    imageUrl: 'https://www.allrecipes.com/thmb/ZhDrBmciWzegNpBWB-5LXEvULao=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Easyspaghettiwithtomatosauce_11715_DDMFS_4x3_2424-8d7bf30b2622465f9dd78a2c6277eeb8.jpg',
    duration: '20 minutes',
    ingredient: [
      '4 Tomatoes',
      '1 tablespoon olive oil',
      '1 onion'
    ],
    steps: [
      'step1',
      'step2'
    ],
    isGlutenFree: false,
    isLactoseFree: true,
    isVegan: false,
    isVegeterian: true),

      Meal(
    id: 'm4', 
    categories: ['c4'], 
    title: 'Spaghetti with tomatoe sauce', 
    affordability: Affordability.affordable, 
    complexity: Complexity.challenging, 
    imageUrl: 'https://www.allrecipes.com/thmb/ZhDrBmciWzegNpBWB-5LXEvULao=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Easyspaghettiwithtomatosauce_11715_DDMFS_4x3_2424-8d7bf30b2622465f9dd78a2c6277eeb8.jpg',
    duration: '20 minutes',
    ingredient: [
      '4 Tomatoes',
      '1 tablespoon olive oil',
      '1 onion'
    ],
    steps: [
      'step1',
      'step2'
    ],
    isGlutenFree: true,
    isLactoseFree: false,
    isVegan: true,
    isVegeterian: true),

      Meal(
    id: 'm5', 
    categories: ['c5'], 
    title: 'Spaghetti with tomatoe sauce', 
    affordability: Affordability.affordable, 
    complexity: Complexity.challenging, 
    imageUrl: 'https://www.allrecipes.com/thmb/ZhDrBmciWzegNpBWB-5LXEvULao=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Easyspaghettiwithtomatosauce_11715_DDMFS_4x3_2424-8d7bf30b2622465f9dd78a2c6277eeb8.jpg',
    duration: '20 minutes',
    ingredient: [
      '4 Tomatoes',
      '1 tablespoon olive oil',
      '1 onion'
    ],
    steps: [
      'step1',
      'step2'
    ],
    isGlutenFree: true,
    isLactoseFree: false,
    isVegan: true,
    isVegeterian: true),

      Meal(
    id: 'm6', 
    categories: ['c6'], 
    title: 'Spaghetti with tomatoe sauce', 
    affordability: Affordability.affordable, 
    complexity: Complexity.challenging, 
    imageUrl: 'https://www.allrecipes.com/thmb/ZhDrBmciWzegNpBWB-5LXEvULao=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Easyspaghettiwithtomatosauce_11715_DDMFS_4x3_2424-8d7bf30b2622465f9dd78a2c6277eeb8.jpg',
    duration: '20 minutes',
    ingredient: [
      '4 Tomatoes',
      '1 tablespoon olive oil',
      '1 onion'
    ],
    steps: [
      'step1',
      'step2'
    ],
    isGlutenFree: true,
    isLactoseFree: false,
    isVegan: true,
    isVegeterian: true),

    Meal(
    id: 'm7', 
    categories: ['c7'], 
    title: 'Spaghetti with tomatoe sauce', 
    affordability: Affordability.affordable, 
    complexity: Complexity.challenging, 
    imageUrl: 'https://www.allrecipes.com/thmb/ZhDrBmciWzegNpBWB-5LXEvULao=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Easyspaghettiwithtomatosauce_11715_DDMFS_4x3_2424-8d7bf30b2622465f9dd78a2c6277eeb8.jpg',
    duration: '20 minutes',
    ingredient: [
      '4 Tomatoes',
      '1 tablespoon olive oil',
      '1 onion'
    ],
    steps: [
      'step1',
      'step2'
    ],
    isGlutenFree: true,
    isLactoseFree: false,
    isVegan: true,
    isVegeterian: true),

    Meal(
    id: 'm8', 
    categories: ['c8'], 
    title: 'Spaghetti with tomatoe sauce', 
    affordability: Affordability.affordable, 
    complexity: Complexity.challenging, 
    imageUrl: 'https://www.allrecipes.com/thmb/ZhDrBmciWzegNpBWB-5LXEvULao=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Easyspaghettiwithtomatosauce_11715_DDMFS_4x3_2424-8d7bf30b2622465f9dd78a2c6277eeb8.jpg',
    duration: '20 minutes',
    ingredient: [
      '4 Tomatoes',
      '1 tablespoon olive oil',
      '1 onion'
    ],
    steps: [
      'step1',
      'step2'
    ],
    isGlutenFree: true,
    isLactoseFree: false,
    isVegan: true,
    isVegeterian: true),


];