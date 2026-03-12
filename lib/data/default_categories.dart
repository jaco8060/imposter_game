import '../models/category.dart';

/// Pre-populated built-in categories with at least 15 words each.
final List<Category> defaultCategories = [
  Category(name: 'Animals', words: [
    'Cat', 'Dog', 'Elephant', 'Lion', 'Tiger', 'Bear', 'Dolphin', 'Eagle',
    'Shark', 'Giraffe', 'Penguin', 'Kangaroo', 'Zebra', 'Rabbit', 'Squirrel',
    'Whale',
  ]),
  Category(name: 'Food', words: [
    'Pizza', 'Burger', 'Pasta', 'Sushi', 'Salad', 'Steak', 'Taco', 'Ice cream',
    'Chocolate', 'Apple', 'Banana', 'Bread', 'Cake', 'Soup', 'Sandwich',
    'Fries',
  ]),
  Category(name: 'Places', words: [
    'Paris', 'New York', 'Tokyo', 'London', 'Sydney', 'Rome', 'Cairo',
    'Barcelona', 'Dubai', 'Los Angeles', 'Moscow', 'Rio', 'Berlin', 'Beijing',
    'Istanbul',
  ]),
  Category(name: 'Sports', words: [
    'Soccer', 'Basketball', 'Baseball', 'Tennis', 'Golf', 'Swimming',
    'Cycling', 'Running', 'Boxing', 'Skiing', 'Surfing', 'Volleyball',
    'Hockey', 'Cricket', 'Rugby',
  ]),
  Category(name: 'Movies', words: [
    'Inception', 'Titanic', 'Avatar', 'Star Wars', 'Jurassic Park',
    'The Matrix', 'Toy Story', 'The Godfather', 'Forrest Gump',
    'The Shawshank Redemption', 'Gladiator', 'Pirates of the Caribbean',
    'The Lion King', 'Back to the Future', 'Jaws',
  ]),
];
