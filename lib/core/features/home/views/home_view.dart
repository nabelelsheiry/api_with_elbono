
import 'package:api_with_elbono/core/constants/app_assets.dart';
import 'package:api_with_elbono/core/constants/app_colors.dart';
import 'package:api_with_elbono/core/constants/app_text_styles.dart';
import 'package:api_with_elbono/core/features/auth/widgets/text_form_field_widget.dart';
import 'package:api_with_elbono/core/features/home/views/root_view.dart';
import 'package:api_with_elbono/core/features/home/widgets/category_widget.dart';
import 'package:api_with_elbono/core/network/api_services.dart';
import 'package:api_with_elbono/core/network/category_dm.dart';
import 'package:api_with_elbono/core/network/dio_client.dart';
import 'package:api_with_elbono/core/network/meal_dm.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late TextEditingController _searchController;
  late Future<List<Meals>> _futureMeal;
  late Future<List<Categories>> _futureCategory;
  List<Categories> categories =[] ;
  Future<void> _loadCategories ()async{
    _futureCategory =  ApiServices(
        DioClient.createDio()
    ).getCategories();
    categories = await _futureCategory;
    setState(() {

    });

  }

  // late final List<String> categories = [
  //   "All",
  //   "Compo",
  //   "Sliders",
  //   "Classic",
  // ];

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  _loadCategories();
   // _futureMeal = ApiServices(
   //   DioClient.createDio()
   // ).getMeals();

  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 50, left: 16, right: 10),
            child: Row(
              children: [
                Hero(
                  tag: "logo",
                  child: Image.asset(
                    AppAssets.branding,
                    color: AppColors.primary,
                    width: 190,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    RootView.changeTab(context, 3);
                  },
                  child: CircleAvatar(
                    backgroundColor: AppColors.primary,
                    radius: 32,
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.surface,
                      child: Icon(
                        CupertinoIcons.person_alt,
                        size: 30,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              const Gap(20),
              Text(
                "Hello, Elbono",
                style: AppTextStyles.grey14w400,
              ),
            ],
          ),
          const Gap(17),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextFormFieldWidget(
              hintText: "Search",
              controller: _searchController,
              prefixIcon: const Icon(Icons.search),
            ),
          ),
          const Gap(25),
          CategoryWidget(categories: categories),
          // Expanded(child: FutureBuilder(future: _futureMeal,
          //     builder: (context, snapshot) {
          //       if(snapshot.connectionState ==ConnectionState.waiting){
          //         return Center(
          //           child: CircularProgressIndicator(),
          //         );
          //       }
          //       if(snapshot.hasError){
          //         return Center(
          //           child:
          //           Text(snapshot.error.toString()),
          //         );
          //       }
          //       final items= snapshot.data!.meals ??[] ;
          //       if(items.isEmpty){
          //         return Center(child: Text("none items here"),);
          //       }
          //       return  GridView.builder( itemCount: items.length,
          //                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,childAspectRatio: 0.7,mainAxisSpacing: 10,crossAxisSpacing: 10),
          //
          //                   padding: EdgeInsets.only(top: 10,left: 10,right: 10),
          //                   itemBuilder:(context, index) {
          //                     return CardWidget(rate: 7.9,
          //                         name: items[index].strMeal?? "none",
          //                         description: items[index].strCountry?? "none",
          //                         image: items[index].strMealThumb??AppAssets.burger1);
          //                   },);
          //     },))
        ],
      ),
    );
  }
}