import 'package:flutter/material.dart';
import 'package:sea_trip_app/features/Ui/Pages/home_screen/tabs/booking_tabs.dart';
import 'package:sea_trip_app/features/Ui/Pages/home_screen/tabs/home_tabs.dart';
import 'package:sea_trip_app/features/Ui/Pages/home_screen/tabs/profile_tabs.dart';
import 'package:sea_trip_app/features/Ui/Pages/home_screen/tabs/search_tabs.dart';
import 'package:sea_trip_app/features/Ui/Pages/home_screen/tabs/trips_tabs.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  List<Widget> tabsList = [
    HomeTabs(),
    SearchTabs(),
    BookingTabs(),
    TripsTabs(),
    ProfileTabs(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabsList[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: selectedIndex,
        showSelectedLabels: true,
        showUnselectedLabels: true,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: [
          _builtBottomNavBarItem(
            selectedIconName: const Icon(Icons.home),
            unSelectedIconName: const Icon(Icons.home_outlined),
            isSelected: selectedIndex == 0,
            label: 'Home',
          ),
          _builtBottomNavBarItem(
            selectedIconName: const Icon(Icons.search),
            unSelectedIconName: const Icon(Icons.search_outlined),
            isSelected: selectedIndex == 1,
            label: 'Search',
          ),
          _builtBottomNavBarItem(
            selectedIconName: const Icon(Icons.book),
            unSelectedIconName: const Icon(Icons.book_outlined),
            isSelected: selectedIndex == 2,
            label: 'Booking',
          ),
          _builtBottomNavBarItem(
            selectedIconName: const Icon(Icons.luggage),
            unSelectedIconName: const Icon(Icons.luggage_outlined),
            isSelected: selectedIndex == 3,
            label: 'Trips',
          ),
          _builtBottomNavBarItem(
            selectedIconName: const Icon(Icons.person),
            unSelectedIconName: const Icon(Icons.person_outlined),
            isSelected: selectedIndex == 4,
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem _builtBottomNavBarItem({
    required Widget selectedIconName,
    required Widget unSelectedIconName,
    required bool isSelected,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: isSelected ? selectedIconName : unSelectedIconName,
      label: label,
    );
  }
}
