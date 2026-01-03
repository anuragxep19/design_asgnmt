import 'package:design/model/product_model.dart';
import 'package:design/service/product_service.dart';
import 'package:design/widgets/favorite_icon.dart';
import 'package:design/widgets/promo_slider.dart';
import 'package:design/widgets/shop_icon.dart';
import 'package:design/widgets/tabs.dart';
import 'package:flutter/material.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  List<ProductModel> products = [];
  @override
  void initState() {
    super.initState();
    ProductService().fetchProducts().then((fetchedProducts) {
      setState(() {
        products = fetchedProducts;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back, color: Colors.black),
        centerTitle: true,
        title: Text(
          'Eyes',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        actions: [ShopIcon(), SizedBox(width: 20)],
      ),
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 10),
              SearchBar(
                padding: WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 10),
                ),
                hintStyle: WidgetStatePropertyAll(
                  TextStyle(color: Colors.grey, fontSize: 18),
                ),
                leading: Icon(Icons.search, color: Colors.grey, size: 25),
                hintText: 'Search mascaras, palettes...',
                backgroundColor: WidgetStatePropertyAll(Colors.grey[50]),
              ),
              SizedBox(height: 20),
              PromoSlider(),
              SizedBox(height: 20),
              Tabs(),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${products.length} Items',
                      style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    label: Text(
                      'Sort',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    icon: Icon(Icons.sort, color: Colors.black, size: 24),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    label: Text(
                      'Filter',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    icon: Icon(
                      Icons.filter_list,
                      color: Colors.black,

                      size: 24,
                    ),
                  ),
                ],
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  mainAxisExtent: 355,
                ),
                itemBuilder: (context, index) {
                  return ProductTile(product: products[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductTile extends StatelessWidget {
  final ProductModel product;
  const ProductTile({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProductImage(images: product.images),
          SizedBox(height: 10),
          Text(
            overflow: TextOverflow.ellipsis,
            product.brand?.toUpperCase() ?? '',
            style: TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Text(
            overflow: TextOverflow.ellipsis,
            product.title ?? '',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          Text.rich(
            overflow: TextOverflow.ellipsis,
            TextSpan(
              children: [
                TextSpan(
                  text: '⭐ ${product.rating ?? 4.9} ',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                TextSpan(
                  text: '(${product.reviewsCount ?? 0})',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                overflow: TextOverflow.ellipsis,
                '\$${product.price ?? 00.00}',
                style: TextStyle(
                  color: Colors.pinkAccent,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.pinkAccent,
                ),
                child: Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProductImage extends StatelessWidget {
  final List<String> images;
  const ProductImage({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey[200],
      ),
      width: 190,
      height: 200,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              images[0],
              fit: BoxFit.cover,
              height: 200,
              width: double.infinity,
            ),
          ),
          Positioned(top: 10, right: 10, child: FavoriteIcon()),
          Positioned(
            bottom: 10,
            left: 10,
            child: SizedBox(
              height: 20,
              child: ListView.separated(
                padding: EdgeInsets.zero,
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: images.length > 1 ? images.length : 0,
                itemBuilder: (context, index) {
                  return CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 8,
                    child: CircleAvatar(
                      radius: 6,
                      backgroundColor: Colors.pinkAccent,
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(width: 5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
