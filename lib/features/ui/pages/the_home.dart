import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:route_ecommerce/core/di/di.dart';
import 'package:route_ecommerce/features/ui/pages/cart_screen/cart_screen.dart';
import 'package:route_ecommerce/features/ui/pages/home_screen/cubit/home_screen_view_model.dart';
import 'package:route_ecommerce/features/ui/pages/home_screen/home_screen.dart';
import 'package:route_ecommerce/features/ui/pages/product_details_screen/product_details_screen.dart';
import 'package:route_ecommerce/features/ui/pages/home_screen/widgets/bottom_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

HomeScreenViewModel viewModel = getIt<HomeScreenViewModel>();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder(
      bloc: viewModel,
      builder: (context, state) {
       return Scaffold(
         body: IndexedStack(
           index: viewModel.selectedIndex,
           children: viewModel.screens,
         ),

         bottomNavigationBar: BottomNavBar(
           currentIndex: viewModel.selectedIndex,
           onTap: viewModel.changeScreen,
         ),
       );
      },
    );
  }
}