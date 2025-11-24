import 'package:ecommerce/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            child: Image.asset('lib/images/11.png', fit: BoxFit.cover,),
          ),
          Center(
            child: GestureDetector(
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                ),
              child: Container(
                width: 300,
                height: 500,
                color: const Color.fromARGB(0, 151, 23, 23),
                child: Column(
                  children: [
                    Image.asset('lib/images/4.jpeg', width : 200, color: Colors.white,),
                    Text("W E L C O M E", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40,color: Colors.white),),
                    const SizedBox(height: 200),
              
                    Container(
                      width: 300,
                      decoration: BoxDecoration(
                      
                        border: Border.all(
                          color: Colors.white,        // Border color
                          width: 5.0,                 // Border width
                          style: BorderStyle.solid,   // Border style
                        ),
                        borderRadius: BorderRadius.circular(100), // Rounded corners
                        
                      ),
                      child: Icon(
                        Icons.start,
                        color: Colors.white,      // Icon color
                        size: 60.0,              // Icon size
                        semanticLabel: 'NEXT',   // Accessibility label
                      ),
                    )
              
                  ],
              
                ),
                
                  
                ),
            ),
          )
        ],
      ),
    );
  }
}
      // Padding(
      //   padding: const EdgeInsets.symmetric(horizontal: 25.0),
      //   child: Center(
      //     child: Column(
      //       mainAxisAlignment: MainAxisAlignment.center,
      //       children: [
      //         //logo
      //         Padding(
      //           padding: const EdgeInsets.all(25.0),
      //           child: Image.asset('lib/images/11.png', height: 240),
      //         ),

      //         const SizedBox(height: 48),

      //         //title
      //         Text(
      //           'just Do It',
      //           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      //         ),
      //         const SizedBox(height: 24),
      //         Text(
      //           'Brand new sneakers and custom kicks make ith premium quality',
      //           style: TextStyle(fontSize: 16, color: Colors.grey),
      //           textAlign: TextAlign.center,
      //         ),

      //         const SizedBox(height: 48),

      //         //start now button
      //         GestureDetector(
      //           onTap: () => Navigator.push(
      //             context,
      //             MaterialPageRoute(builder: (context) => HomePage()),
      //           ),
      //           child: Container(
      //             decoration: BoxDecoration(
      //               color: Colors.grey[900],
      //               borderRadius: BorderRadius.circular(12),
      //             ),
      //             child: Padding(
      //               padding: const EdgeInsets.all(25),
      //               child: Center(
      //                 child: const Text(
      //                   'Shop Now',
      //                   style: TextStyle(
      //                     color: Colors.white,
      //                     fontWeight: FontWeight.bold,
      //                     fontSize: 16,
      //                   ),
      //                 ),
      //               ),
      //             ),
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
    
    // );

