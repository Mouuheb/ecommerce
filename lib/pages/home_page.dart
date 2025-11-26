import 'package:ecommerce/components/bottom_nav_bar.dart';
import 'package:ecommerce/pages/intro_page.dart';
import 'package:ecommerce/screens/home_screen.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //this selected index is control the bottom nav bar
  int _selectedIndex = 0;
  //this method will update our selected index
  //whe the user taps on the bottom bar
  void navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // pages to display
  final List<Widget> _pages = [
    // shop page
    const HomeScreen(),
    const HomeScreen(),
    const HomeScreen(),
    const HomeScreen()

    //cart page

    // const CartPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: MyBottomNavBar(
        onTabChange: (index) => navigateBottomBar(index),
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Padding(
              padding: const EdgeInsets.only(left: 12.0),
              child: Icon(Icons.menu, color: Colors.black),
            ),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ),

      drawer: Drawer(
          backgroundColor: Colors.grey[900],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  // logo
              DrawerHeader(child: Image.asset(
                'lib/images/4.jpeg',
                color: Colors.white,
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25 ),
                child: Divider(
                  color: Colors.grey[800],
                ),
              ),

              //other pages
              const Padding(
                padding: EdgeInsets.only(left:25.0),
                child: ListTile(
                  leading: Icon(Icons.home , color: Colors.white,),
                  title: Text(
                    'Home',
                    style: TextStyle(color: Colors.white),
                    ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(left:25.0),
                child: ListTile(
                  leading: Icon(Icons.info , color: Colors.white,),
                  title: Text(
                    'About',
                    style: TextStyle(color: Colors.white),
                    ),
                ),
              ),

                ],
              ),
              
              const Padding(
                padding: EdgeInsets.only(left:25.0, bottom: 25),
                child: ListTile(
                  leading: Icon(Icons.logout , color: Colors.white,),
                  title: Text(
                    'Logout',
                    style: TextStyle(color: Colors.white),
                    ),
                ),
              ),
            ],
          ),
        ),
        body:
         SingleChildScrollView(child: 
         _pages[_selectedIndex],
         ),
         


    );
  }
}
