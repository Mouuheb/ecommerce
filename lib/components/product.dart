import 'package:ecommerce/models/product.dart';
import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  final Product product;
  const ProductItem({Key? key, required this.product}) : super(key: key);
  

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.black,    // Border color
          width: 2.0,           // Border width
        ),
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        
        children: [
          Expanded(
            flex: 5,
            child: Container(
              
              child: product.image != null
                    ? Image.network(
                      
                        'http://127.0.0.1:8000'+product.image!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.shopping_bag, size: 50);
                        },
                      )
                    : Icon(Icons.shopping_bag, size: 50),
            )
          ),
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),


            child: Padding(
              

              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                
                crossAxisAlignment: CrossAxisAlignment.start,
                
                children: [
                  Text(
                    product.name,
                    
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: Colors.white,
                      
                    ),
                  ),
                  product.sold>0
                  ?Text(
                    'sold ' + product.sold.toString()+'%',
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.red,
                      fontSize: 15,
                    ),
                  )
                  :Text('')
                  ,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$'+product.price.toStringAsFixed(2),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.white,
                          
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 25,
                          ),
                          Text(
                            product.averageRating.toStringAsFixed(1),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.white,

                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,

                          )
                        ],
                      )
                      
              
                    ],
                  )
                ],
              ),
            ),
          ))
        ],
      ),
    );
  }
}