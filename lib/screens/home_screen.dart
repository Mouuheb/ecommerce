import 'package:ecommerce/screens/products_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void addShoeToCart(
    // Shoe shoe
  ) {
    // Provider.of<Cart>(context , listen: false).addIteamToCart(shoe);

    //alert the user, shoe successfullly added
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('successfully added!'),
        content: Text('Check your cart'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      //search
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.stretch, // This makes children take full width
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(100),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('search', style: TextStyle(color: Colors.grey)),
                Icon(Icons.search, color: Colors.grey),
              ],
            ),
          ),

          // best/future
          Padding(
            padding: const EdgeInsets.only(left: 30),
            child: SizedBox(
              height: 200, // Set your desired height here
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Container(
                    // width: 300,
                    // height: 20,
                    margin: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: const Color.fromARGB(255, 150, 25, 25),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Image.asset(
                        'lib/images/55.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    // width: 300,
                    // height: 20,
                    margin: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: const Color.fromARGB(255, 150, 25, 25),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Image.asset(
                        'lib/images/66.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          //cattigories
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              "catigories",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.grey[800],
              ),
            ),
          ),
          SizedBox(
            height: 70, // Set your desired height here
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.black,
                  ),
                  width: 100,
                  // height: 20,
                  alignment: Alignment.center,

                  margin: EdgeInsets.all(8),
                  child: Text(
                    "Men",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.black,
                  ),
                  width: 100,
                  // height: 20,
                  alignment: Alignment.center,

                  margin: EdgeInsets.all(8),
                  child: Text(
                    "Women",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.black,
                  ),
                  width: 100,
                  // height: 20,
                  alignment: Alignment.center,

                  margin: EdgeInsets.all(8),
                  child: Text(
                    "Boy",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.black,

                    // border: Border.all(
                    // color: Colors.black,
                    // width: 4.0,
                    // ),
                  ),
                  width: 100,
                  // height: 20,
                  alignment: Alignment.center,

                  margin: EdgeInsets.all(8),
                  child: Text(
                    "Girl",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),

          //fussh scale
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text("catigories",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.grey[800],
              ),
              ),
          ),
          SizedBox(
            height: 70, // Set your desired height here
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.black,
                  ),
                  width: 100,
                  // height: 20,
                  alignment: Alignment.center,

                  margin: EdgeInsets.all(8),
                  child: Text(
                    "All",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.black,
                  ),
                  width: 100,
                  // height: 20,
                  alignment: Alignment.center,

                  margin: EdgeInsets.all(8),
                  child: Text(
                    "Sold",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.black,
                  ),
                  width: 100,
                  // height: 20,
                  alignment: Alignment.center,

                  margin: EdgeInsets.all(8),
                  child: Text(
                    "New",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.black,

                    // border: Border.all(
                    // color: Colors.black,
                    // width: 4.0,
                    // ),
                  ),
                  width: 100,
                  // height: 20,
                  alignment: Alignment.center,

                  margin: EdgeInsets.all(8),
                  child: Text(
                    "Best",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),

          //products
          ProductsScreen(),
        ],
      ),
    );
  }
}
