import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// DIET MODEL
class DietModel {
  String name;
  String iconPath;
  String level;
  String duration;
  String calorie;
  Color boxColor;
  bool viewIsSelected;

  DietModel({
    required this.name,
    required this.iconPath,
    required this.level,
    required this.duration,
    required this.calorie,
    required this.boxColor,
    required this.viewIsSelected
  });

  static List < DietModel > getDiets() {
    List < DietModel > diets = [];

    diets.add(
      DietModel(
       name: 'Honey Pancake',
       iconPath: 'assets/icons/honey-pancakes.svg',
       level: 'Easy',
       duration: '30mins',
       calorie: '180kCal',
       viewIsSelected: true,
       boxColor: Color(0xff9DCEFF)
      )
    );

    diets.add(
      DietModel(
       name: 'Canai Bread',
       iconPath: 'assets/icons/canai-bread.svg',
       level: 'Easy',
       duration: '20mins',
       calorie: '230kCal',
       viewIsSelected: false,
       boxColor: Color(0xffEEA4CE)
      )
    );

    return diets;
  }
}

// POPULER MODEL
class PopularDietsModel {
  String name;
  String iconPath;
  String level;
  String duration;
  String calorie;
  bool boxIsSelected;

  PopularDietsModel({
    required this.name,
    required this.iconPath,
    required this.level,
    required this.duration,
    required this.calorie,
    required this.boxIsSelected
  });

  static List < PopularDietsModel > getPopularDiets() {
    List < PopularDietsModel > popularDiets = [];

    popularDiets.add(
      PopularDietsModel(
       name: 'Blueberry Pancake',
       iconPath: 'assets/icons/blueberry-pancake.svg',
       level: 'Medium',
       duration: '30mins',
       calorie: '230kCal',
       boxIsSelected: true,
      )
    );

    popularDiets.add(
      PopularDietsModel(
       name: 'Salmon Nigiri',
       iconPath: 'assets/icons/salmon-nigiri.svg',
       level: 'Easy',
       duration: '20mins',
       calorie: '120kCal',
       boxIsSelected: false,
      )
    );

    return popularDiets;
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<DietModel> diets = DietModel.getDiets();
  final List<PopularDietsModel> popularDiets =
    PopularDietsModel.getPopularDiets();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // APPBAR
      appBar: AppBar(
        title: Text('Breakfast', 
        style: TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.bold
        ),
        ),
        backgroundColor: Color(0xFFFFFFFF),
        elevation: 0.0,
        centerTitle: true,
        // ICON ARROW BACK
        leading: Container(
          margin: EdgeInsets.all(5),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Color(0xffF7F8F8),
            borderRadius: BorderRadius.circular(10),
          ),
          child: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        // ICON MORE
        actions: [
          Container(
          margin: EdgeInsets.all(5),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Color(0xffF7F8F8),
            borderRadius: BorderRadius.circular(10),
          ),
          child: IconButton(
            icon: Icon(Icons.more_horiz),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        ],
      ),

      // BACKGROUND COLOR
      backgroundColor: const Color.fromARGB(255, 238, 238, 238),

      // SHADOW SEARCH
      body: SingleChildScrollView(
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 40, left: 20, right: 20),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Color(0xff1D1617).withValues(alpha: 0.5),
                  blurRadius: 10,
                  spreadRadius: 0.0
                )
              ]
            ),
            //  SEARCH
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.all(15),
                hintText: 'Search Pancake',
                hintStyle: TextStyle(
                  color: Color(0xffDDDADA)
                ),
                  // ICON SEARCH
                prefixIcon: Icon(Icons.search),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  // GARIS VERTIKAL
                   Container(
                    width: 1,
                    height: 25,
                    color: Colors.grey.shade300,
                  ),
                  SizedBox(width: 10),
                  // ICON FILTER
                  Icon(Icons.tune),
                  SizedBox(width: 10),
                ],
              ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none
                )
              ),
            ),
          ),
      
        // CATEGORY
        SizedBox(height: 40),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 20), 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Category',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w600
                ),
              ),
            ],
          ),
        ),
        // LIST ITEM
        SizedBox(height: 15),
        SizedBox(
          height: 150,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 25),
            itemCount: 4,
            itemBuilder: (context, index){
              List categories = [
                {
                  'name': 'Salad',
                  'image': 'assets/icons/plate.svg',
                  'color': Colors.blue.shade100,
                },
                {
                  'name': 'Cake',
                  'image': 'assets/icons/pancakes.svg',
                  'color': Colors.pink.shade100,
                },
               {
                  'name': 'Pie',
                  'image': 'assets/icons/pie.svg',
                  'color': Colors.blue.shade100,
                },
                {
                  'name': 'Smoothie',
                  'image': 'assets/icons/orange-snacks.svg',
                  'color': Colors.pink.shade100,
                },
              ];
              return MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                 onTap: () {
                  Navigator.pop(context);
                },
              child: Container(
                width: 115,
                margin: EdgeInsets.only(right: 15),
                decoration: BoxDecoration(
                color: categories[index]['color'],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                    padding: EdgeInsets.all(8),
                    child: SvgPicture.asset(
                      categories[index]['image'],
                      fit: BoxFit.contain,
                    ),
                  ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    categories[index]['name'],
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            ),
            );
            },
          ),
        ),

        // Recomendation Diet
        SizedBox(height: 40,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                'Recomendation\nfor diet',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w600
                ),
              ),
            ),
          ],
        ),

        // FOOD RECOMENDATION
        SizedBox(height: 15,),
        SizedBox(
          // color: Colors.black,
          height: 240,
          child: ListView.separated(
            itemBuilder: (context, index){
              return MouseRegion(
                cursor: SystemMouseCursors.click,
                child: Container(
                width: 280,
                decoration: BoxDecoration(
                  color: diets[index].boxColor,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SvgPicture.asset(
                      diets[index].iconPath,
                    width: 80,
                    height: 80,
                  ),
                  Text(
                    diets[index].name,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                      fontSize: 16
                    ),
                  ),
                  // FOOD DETAIL
                  Text(
                     '${diets[index].level} | ${diets[index].duration} | ${diets[index].calorie}',
                      style: const TextStyle(
                        color: Color(0xff7B6F72),
                        fontSize: 13,
                        fontWeight: FontWeight.w400
                    ),
                  ),
                  // VIEW
                  Container(
                    height: 45,
                    width: 130,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xff9DCEFF),
                          Color(0xff92A3FD)
                        ] 
                      ),
                      borderRadius: BorderRadius.circular(50)
                    ),
                    child: Center(
                      child: Text(
                        'view',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 14
                        ),
                      ),
                    ),
                  )
                  ],
                ),
              ),
              );
            },
            separatorBuilder: (context, index) => SizedBox(width: 25,),
            itemCount: diets.length,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(
              left: 20,
              right: 20
          ),
        ),
        ),

        // POPULAR
SizedBox(height: 40),

Container(
  width: double.infinity,
  padding: const EdgeInsets.only(left: 20),
  child: Text(
    'Popular',
    style: TextStyle(
      color: Colors.black,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
  ),
),

SizedBox(height: 15),

ListView.separated(
  itemCount: popularDiets.length,
  shrinkWrap: true,
  physics: NeverScrollableScrollPhysics(),
  separatorBuilder: (context, index) => SizedBox(height: 25),
  padding: EdgeInsets.only(
    left: 20,
    right: 20,
  ),
  itemBuilder: (context, index) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Color(0xff1D1617).withOpacity(0.07),
            offset: Offset(0, 10),
            blurRadius: 40,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SvgPicture.asset(
            popularDiets[index].iconPath,
            width: 65,
            height: 65,
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                popularDiets[index].name,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),

              SizedBox(height: 5),

              Text(
                '${popularDiets[index].level} | ${popularDiets[index].duration} | ${popularDiets[index].calorie}',
                style: const TextStyle(
                  color: Color(0xff7B6F72),
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          Icon(Icons.arrow_forward_ios),
        ],
      ),
    );
  },
),

SizedBox(height: 40),

        ],
      ),
      ),

    );
  }
}