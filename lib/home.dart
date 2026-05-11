import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:grabber_app/app_colors.dart';
import 'package:grabber_app/model.dart';
import 'package:grabber_app/product_item.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> items = [
    'assets/banners/Slider 1.png',
    'assets/banners/Slider 2.png',
    'assets/banners/Slider 3.png',
  ];

  List<CategoryModel> categories = [
    CategoryModel(name: 'Fruits', image: 'assets/category/fruits.png'),
    CategoryModel(
      name: 'Milk & Eggs',
      image: 'assets/category/milk and eggs.png',
    ),
    CategoryModel(name: 'Beverages', image: 'assets/category/beverages.png'),
    CategoryModel(name: 'Laundry', image: 'assets/category/laundry.png'),
    CategoryModel(name: 'Vegetables', image: 'assets/category/veges.png'),
  ];

  List<FruitModel> fruits = [
    FruitModel(image: 'assets/fruits/banana.png', name: 'Banana', price: 3.99),
    FruitModel(image: 'assets/fruits/pepper.png', name: 'Pepper', price: 2.99),
    FruitModel(image: 'assets/fruits/orange.png', name: 'Orange', price: 3.99),
    FruitModel(image: 'assets/category/milk and eggs.png', name: 'Eggs', price: 3.99),
  ];

  List busketList = [];

  void toggleSelection(FruitModel fruit) {
    setState(() {
      if (busketList.contains(fruit)) {
        busketList.remove(fruit);
      } else {
        busketList.add(fruit);
      }
    });
  }

  bool isSelected(FruitModel fruit) => busketList.contains(fruit);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: SizedBox.shrink(),
        leadingWidth: 0,
        title: Row(
          children: [
            Icon(Icons.delivery_dining_outlined),
            const SizedBox(width: 10),
            Text('61 Hopper street..'),
            const SizedBox(width: 10),
            Icon(Icons.keyboard_arrow_down_rounded, size: 34),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.shopping_basket_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // BANNER!!!!!!!
            CarouselSlider.builder(
              itemCount: items.length,
              itemBuilder:
                  (BuildContext context, int itemIndex, int pageViewIndex) =>
                      Image.asset(items[itemIndex]),
              options: CarouselOptions(
                height: 170,
                aspectRatio: 1,
                viewportFraction: 0.6,
                autoPlay: true,
                autoPlayAnimationDuration: Duration(seconds: 2),
                autoPlayInterval: Duration(seconds: 1),
                enlargeCenterPage: true,
                autoPlayCurve: Curves.linear,
                enableInfiniteScroll: true,
              ),
            ),

            // CATEGORY
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: List.generate(categories.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Column(
                        children: [
                          Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              shape: BoxShape.circle,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(
                                categories[index].image,
                                width: 70,
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            categories[index].name,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Fruits',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  Text(
                    'See all',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            //FRUITS ITEMS
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(fruits.length, (index) {
                  return ProductItem(
                    image: fruits[index].image,
                    name: fruits[index].name,
                    rating: fruits[index].rating,
                    price: fruits[index].price,
                    onTap: () => toggleSelection(fruits[index]),
                    icon: isSelected(fruits[index])
                        ? Icon(Icons.close)
                        : Icon(Icons.add),
                  );
                }),
              ),
            ),

            // CART
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Container(
                width: double.infinity,
                height: 77,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 215,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: busketList.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(left: 4.0),
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(
                                  busketList[index].image,
                                  width: 50,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Spacer(),
                    Container(width: 2, height: 40, color: Colors.white),
                    const SizedBox(width: 10),
                    Text(
                      'View Basket',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Icon(Icons.shopping_basket_outlined, color: Colors.white),
                    const SizedBox(width: 10),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
