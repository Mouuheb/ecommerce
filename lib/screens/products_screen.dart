import 'package:ecommerce/components/product.dart';
import 'package:ecommerce/services/api_service.dart';
import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final ApiService _apiService = ApiService();
  List<Product> _products = [];
  bool _isLoading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

    Future<void> _loadData() async {
    try {
      final products = await _apiService.getProducts();

      setState(() {
        _products = products;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load data: $e';
        _isLoading = false;
      });
    }
  }



  Widget build(BuildContext context) {
    return _isLoading
          ? _buildLoading()
          : _error.isNotEmpty
              ? _buildError()
              : _buildContent();
  }
  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading products...'),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red),
          SizedBox(height: 16),
          Text(
            'Error Loading Data',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              _error,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: _loadData,
            child: Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          //_buildSearchBar(),
          
          // Categories Section
          //_buildCategoriesSection(),
          
          // Featured Products Section
          //if (_featuredProducts.isNotEmpty) _buildFeaturedSection(),
          
          // Best Selling Products Section
          //if (_bestSellingProducts.isNotEmpty) _buildBestSellingSection(),
          
          // All Products Section
          _buildAllProductsSection(),
        ],
      ),
    );
  }

    Widget _buildAllProductsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'All Products',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 8),
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.7,
          ),
          itemCount: _products.length,
          
          itemBuilder: (context, index) {
            
            return ProductItem(product: _products[index]);
          },
        ),
      ],
    );
  }

}



   // return GridView.builder(
    //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //     crossAxisCount: 2, // number of items in a row
    //     crossAxisSpacing: 10, // spacing between columns
    //     mainAxisSpacing: 10, // spacing between rows
    //     childAspectRatio: 0.7, // width / height ratio (adjust as needed)
    //   ),
    //   itemCount: products.length,
    //   itemBuilder: (context, index) {
    //     final product = products[index];
    //     return Container(
    //       width: 100,
    //       height: 100,
    //       color: Colors.amber,
    //     );
    //     // return ProductItem();
    //   },
    // );