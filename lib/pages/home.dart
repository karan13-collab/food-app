import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:projects/models/category_model.dart';
import 'package:projects/models/diet_model.dart';
import 'package:projects/pages/honey_pancake.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  List<CategoryModel> categories=[];
  List<DietModel> diets=[];

  void _getCategories(){
    categories=CategoryModel.getCategories();
  }

  void _getDiets(){
    diets=DietModel.getDiets();
  }

  void _getInitialInfo(){
    categories=CategoryModel.getCategories();
    diets=DietModel.getDiets();
  }

  @override
  Widget build(BuildContext context) {
    _getInitialInfo();
    return Scaffold(appBar: appBar(),
    backgroundColor: Colors.white,
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(top: 40,left: 20,right: 20),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.11),
              blurRadius: 40,
              spreadRadius: 0.0
            )
          ]
        ),
        child: TextField(
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
              contentPadding: EdgeInsets.all(15),
              hintText: 'Search Pancake',
              hintStyle: TextStyle(
                color: Color(0xffDDDADA),
                fontSize: 14
              ),
              prefixIcon: Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset('assets/icons/search.svg',height: 7,width: 7,)),
              suffixIcon: Container(
                width: 100,
                child: IntrinsicHeight(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      VerticalDivider(
                        color: Colors.black,
                        indent: 10,
                        endIndent: 10,
                        thickness: 0.1,
                      ),
                      Padding(
                          padding: const EdgeInsets.all(12),
                          child: SvgPicture.asset('assets/icons/filter.svg',height: 20,width: 20,)),
                    ],
                  ),
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none
              )
          ),
        ),
        ),
        SizedBox(height: 40,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left:20.0),
              child: Text('Category',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.w600
              ),),
            ),
            SizedBox(height: 15,),
            Container(
              height: 120,
              child: ListView.separated(
                  itemCount: categories.length,
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.only(
                    left: 20,
                    right: 20
                  ),
                  separatorBuilder: (context,index) => SizedBox(width: 25,),
                  itemBuilder: (context,index){
                return Container(
                  width: 100,
                  decoration: BoxDecoration(
                    color: categories[index].boxColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(16),

                  ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SvgPicture.asset(categories[index].iconPath),
                          ),
                        ),
                        Text(
                          categories[index].name,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontSize: 14
                          ),
                        )
                      ],
                    )
                );
              }),
            )
          ],
        ),
        SizedBox(height: 40,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left:20.0),
              child: Text('Recommendation\nfor Diet',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.w600
                ),),
            ),
            SizedBox(height: 15,),
            Container(
              height: 240,
              child: ListView.separated(itemBuilder: (context, index){
                return Container(
                  width: 210,
                  decoration: BoxDecoration(
                    color: diets[index].boxColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(child: SvgPicture.asset(diets[index].iconPath)),
                      Text(
                        diets[index].name,
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                        color: Colors.black,
                        fontSize: 16),
                      ),
                      Text(
                        diets[index].level+' | '+diets[index].duration+' | '+diets[index].calorie,
                        style: TextStyle(
                          color: Color(0xff786F72),
                          fontSize: 13,
                          fontWeight: FontWeight.w400
                      ),

                      ),
                      Padding(
                        padding: const EdgeInsets.only(top:5.0,bottom: 10.0),
                        child: Container(
                          height: 35,
                          width: 80,
                          child: Center(
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const HoneyPancakeDetailPage()),
                                );
                              },
                              child: const Text("View"),
                            )

                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [diets[index].viewSelected?Color(0xff9DCEFF):Colors.transparent,
                                                              diets[index].viewSelected?Color(0xff92A3FD):Colors.transparent]),
                            borderRadius: BorderRadius.circular(50)
                          ),
                        ),
                      )
                    ],
                  ),
                );
              }, separatorBuilder: (context,index) => SizedBox(width: 25,), itemCount: diets.length,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(
                left: 20,
                right: 20
              ),),
            )
          ],
        )
      ],
    ));

  }
  AppBar appBar() {
    return AppBar(
      title: Text(
        'Breakfast',
        style: TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Colors.white,
      elevation: 0.0,
      centerTitle: true,
      leading: GestureDetector(
        onTap: () {
          // Handle back navigation
        },
        child: Container(
          margin: EdgeInsets.all(17),
          alignment: Alignment.center,
          child: SvgPicture.asset('assets/icons/left-arrow.svg'),
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: Color(0xffF7F8F8),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () {
            // Handle action
          },
          child: Container(
            margin: EdgeInsets.all(10),
            alignment: Alignment.center,
            child: SvgPicture.asset('assets/icons/dots-two-horizontal.svg'),
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: Color(0xffF7F8F8),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}
