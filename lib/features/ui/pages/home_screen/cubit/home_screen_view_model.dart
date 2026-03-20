import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:route_ecommerce/features/ui/pages/home_screen/cubit/homeScreenStates.dart';

import '../../cart_screen/cart_screen.dart';
import '../../product_details_screen/product_details_screen.dart';
import '../home_screen.dart';
@injectable
class HomeScreenViewModel extends Cubit<HomeScreenStates> {
  HomeScreenViewModel():super(HomeScreenIntialState());

  int selectedIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
     ProductDetailsScreen(),
     CartScreen(),
     ProductDetailsScreen(),
  ];

  void changeScreen(int index) {
    selectedIndex = index;
  }

}