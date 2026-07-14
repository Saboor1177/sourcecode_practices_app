import 'package:flutter/material.dart';
import 'package:practices_app/core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_text.dart';
import '../../items detail/view/items_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> name = ["ali", 'khan', 'hamza', "abdul"];
  final List<String> des = [
    "i am ali from rawalpindi",
    'i am khan from islamabad',
    'i am hamza from peshawar',
    "i am abdul from lahore",
  ];
  final List<String> image = [
   AppAssets.classic,
   AppAssets.cottonShirt,
   AppAssets.faux,
   AppAssets.gold,
   AppAssets.slimFit,
   AppAssets.slimGold,
  ];

  @override
  Widget build(BuildContext context) {
    late final mediaQuery = MediaQuery.of(context).size;

    late final widthPixel = mediaQuery.width < 600
        ? 220
        : mediaQuery.width < 1200
        ? 240
        : 300;
    late final double heightPixel = mediaQuery.height < 600
        ? 180
        : mediaQuery.height < 1400
        ? 260
        : 350;

    late final counter = mediaQuery.width < 600
        ? 2
        : mediaQuery.width < 900
        ? 3
        : 5;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.textGrey,
        title: Center(
          child: RichText(
            text: const TextSpan(
              style: TextStyle(fontWeight: FontWeight.bold),
              children: [
                TextSpan(
                  text: "Source ",
                  style: TextStyle(fontSize: AppSizes.text40, color: AppColors.primary),
                ),
                TextSpan(
                  text: "Code",
                  style: TextStyle(fontSize: AppSizes.text30, color: AppColors.textWhite),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: heightPixel * 0.01),
          child: Column(
            children: [
              RichText(
                text: const TextSpan(
                  style: TextStyle(fontWeight: FontWeight.bold),
                  children: [
                    TextSpan(
                      text: "Hello ",
                      style: TextStyle(fontSize: AppSizes.text30, color: AppColors.primary),
                    ),
                    TextSpan(
                      text: "Saboor",
                      style: TextStyle(fontSize: AppSizes.text35, color: AppColors.textGrey),
                    ),
                  ],
                ),
              ),
              SizedBox(height: heightPixel * 0.01),
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: mediaQuery.height * 0.01,
                  horizontal: widthPixel * 0.02,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                     AppStrings.course,
                      style: TextStyle(fontSize: AppSizes.text35, color: AppColors.textGrey),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 5),

              const Text(
                "ListView.Builder",
                style: TextStyle(fontSize: AppSizes.text20, color: AppColors.primary),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                itemBuilder: (BuildContext context, int index) {
                  String currentImage = image[index % image.length];
                  String currentName = name[index % name.length];
                  String currentDes = des[index % des.length];
                  String heroTag = "list_$index";

                  return Padding(
                    padding: const EdgeInsets.only(left: 15, bottom: 20),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) {
                                  return ItemsScreen(
                                    image: currentImage,
                                    des: currentDes,
                                    name: currentName,
                                    heroTag: heroTag,
                                  );
                                },
                              ),
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(
                              horizontal: heightPixel * 0.01,
                              vertical: widthPixel * 0.01,
                            ),
                            height: heightPixel * 0.85,
                            width: widthPixel * 0.7,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Hero(
                                  tag: heroTag,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      currentImage,
                                      height: heightPixel * 0.3,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                  child: CustomText1(
                                    text: AppStrings.title,
                                    fontSize: AppSizes.text14,
                                  ),

                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                  child: CustomText1(
                                    text: currentName,
                                    fontSize: AppSizes.text14,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                  child:CustomText1(
                                    text: AppStrings.description,
                                    fontSize: AppSizes.text14,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                  child: CustomText1(
                                    text: currentDes,
                                    fontSize: AppSizes.text14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: heightPixel * 0.05,
                            vertical: widthPixel * 0.05,
                          ),
                          height: heightPixel * 0.85,
                          width: widthPixel * 0.9,
                          decoration: BoxDecoration(
                            color: AppColors.textGrey,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              'assets/images/cotton_t_shirt.jpeg',
                              height: heightPixel * 0.4,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const Text(
                "Grid.Builder",
                style: TextStyle(fontSize: AppSizes.text20, color: AppColors.primary),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: image.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: counter,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (BuildContext context, int index) {
                  String currentImage = image[index % image.length];
                  String currentName = name[index % name.length];
                  String currentDes = des[index % des.length];
                  String heroTag = "grid_$index";

                  return InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return ItemsScreen(
                              image: currentImage,
                              des: currentDes,
                              name: currentName,
                              heroTag: heroTag,
                            );
                          },
                        ),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: widthPixel * 0.02,
                        vertical: heightPixel * 0.02,
                      ),
                      child: Container(
                        height: heightPixel * 0.85,
                        width: widthPixel * 0.7,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Hero(
                                tag: heroTag,
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(14),
                                  ),
                                  child: Image.asset(
                                    currentImage,
                                    height: heightPixel * 0.5,
                                    width: widthPixel * 1.3,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: widthPixel * 0.02,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText1(
                                      text: AppStrings.title,
                                      fontSize: AppSizes.text14,
                                    ),
                                    CustomText1(
                                      text: currentName,
                                      fontSize: AppSizes.text14,
                                    ),
                                    const SizedBox(height: 2),
                                    CustomText1(
                                      text: AppStrings.title,
                                      fontSize: AppSizes.text14,
                                    ),
                                    CustomText1(
                                      text: currentDes,
                                      fontSize: AppSizes.text14,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              // SizedBox(height: mediaQuery.height * 0.01),
            ],
          ),
        ),
      ),
    );
  }
}

// Row(
//   children: [
//     Container(
//       margin: EdgeInsets.symmetric(
//         horizontal: mediaQuery.height * 0.01,
//       ),
//       height: mediaQuery.height * 0.21,
//       width: mediaQuery.height * 0.21,
//       decoration: BoxDecoration(
//         color: Colors.grey,
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Image.asset(
//         'assets/images/faux_leather_moto.jpeg',
//         fit: BoxFit.cover,
//       ),
//     ),
//     Container(
//       height: mediaQuery.height * 0.21,
//       width: mediaQuery.height * 0.21,
//       decoration: BoxDecoration(
//         color: Colors.grey,
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Image.asset(
//         'assets/images/white_gold_promise_ring.jpeg',
//         fit: BoxFit.cover,
//       ),
//     ),
//   ],
// ),
// SizedBox(height: mediaQuery.height * 0.01),
// SingleChildScrollView(
//   scrollDirection: Axis.horizontal,
//   child: Row(
//     children: [
//       Container(
//         margin: EdgeInsets.symmetric(
//           vertical: mediaQuery.width * 0.02,
//           horizontal: mediaQuery.height * 0.01,
//         ),
//         height: mediaQuery.height * 0.21,
//         width: mediaQuery.height * 0.21,
//         decoration: BoxDecoration(
//           color: Colors.grey,
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: Image.asset(
//           'assets/images/faux_leather_moto.jpeg',
//           fit: BoxFit.cover,
//         ),
//       ),
//       SizedBox(width: mediaQuery.width * 0.1),
//       Container(
//         height: mediaQuery.height * 0.21,
//         width: mediaQuery.height * 0.21,
//         decoration: BoxDecoration(
//           color: Colors.grey,
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: Image.asset(
//           'assets/images/faux_leather_moto.jpeg',
//           fit: BoxFit.cover,
//         ),
//       ),
//       SizedBox(width: mediaQuery.width * 0.1),
//       Container(
//         height: mediaQuery.height * 0.21,
//         width: mediaQuery.height * 0.21,
//         decoration: BoxDecoration(
//           color: Colors.grey,
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: Image.asset(
//           'assets/images/faux_leather_moto.jpeg',
//           fit: BoxFit.cover,
//         ),
//       ),
//     ],
//   ),
// ),
